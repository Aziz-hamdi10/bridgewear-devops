pipeline {
    agent any

    triggers {
        pollSCM('H/5 * * * *')
    }

    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
        timeout(time: 60, unit: 'MINUTES')
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    parameters {
        booleanParam(name: 'RUN_UNIT_TESTS', defaultValue: true, description: 'Run backend unit tests')
        booleanParam(name: 'RUN_INTEGRATION_TESTS', defaultValue: false, description: 'Run backend integration tests')
        booleanParam(name: 'RUN_FRONTEND_TESTS', defaultValue: false, description: 'Run Flutter frontend tests')
        booleanParam(name: 'PUSH_IMAGES', defaultValue: true, description: 'Push images to Docker Hub')
        booleanParam(name: 'DEPLOY_TO_AWS', defaultValue: false, description: 'Deploy to Kubernetes AWS')
        booleanParam(name: 'LAB_MODE', defaultValue: false, description: 'Allow deployment to restricted laboratory with synthetic data only')
    }

    environment {
        BACKEND_IMAGE = 'azizhamdii/bridgewear-backend'
        FRONTEND_IMAGE = 'azizhamdii/bridgewear-frontend'
        K8S_NAMESPACE = 'bridgewear'
        HELM_RELEASE = 'bridgewear'
        HELM_CHART = 'helm/bridgewear'
        API_URL = '/api'
        NODE_IMAGE = 'node:22-bookworm'
    }

    stages {
        stage('Checkout') {
            steps {
                deleteDir()
                checkout scm
                script {
                    def gitCommit = sh(script: 'git rev-parse --short HEAD', returnStdout: true).trim()
                    env.IMAGE_TAG = "${env.BUILD_NUMBER}-${gitCommit}"
                }
                sh '''
                    git log -1 --oneline
                    echo "Docker image tag: $IMAGE_TAG"
                '''
            }
        }

        stage('Check Tools') {
            steps {
                sh '''
                    git --version
                    docker --version
                    kubectl version --client
                    helm version
                    df -h
                    docker system df
                '''
                script {
                    if (params.DEPLOY_TO_AWS && !params.PUSH_IMAGES) {
                        error('Deployment requires PUSH_IMAGES=true')
                    }
                    if (params.DEPLOY_TO_AWS && !params.LAB_MODE &&
                        (!params.RUN_UNIT_TESTS || !params.RUN_INTEGRATION_TESTS || !params.RUN_FRONTEND_TESTS)) {
                        error('Deployment requires all tests to be enabled')
                    }
                    if (params.LAB_MODE) {
                        echo 'WARNING: LAB MODE ENABLED - restricted network and synthetic data only'
                    }
                }
            }
        }

        stage('Backend - Install Dependencies') {
            when { expression { params.RUN_UNIT_TESTS || params.RUN_INTEGRATION_TESTS } }
            steps {
                dir('backend') {
                    sh '''
                        docker run --rm \\
                            --user "$(id -u):$(id -g)" \\
                            -e HOME=/tmp -e CI=true -e NODE_ENV=test \\
                            -v "$PWD:/app" -w /app "$NODE_IMAGE" \\
                            sh -ec 'mkdir -p quality/reports; npm ci --include=dev'
                    '''
                }
            }
        }

        stage('Backend - Unit Tests') {
            when { expression { params.RUN_UNIT_TESTS } }
            steps {
                dir('backend') {
                    sh '''
                        docker run --rm \\
                            --user "$(id -u):$(id -g)" \\
                            -e HOME=/tmp -e CI=true -e NODE_ENV=test \\
                            -v "$PWD:/app" -w /app "$NODE_IMAGE" \\
                            sh -ec 'mkdir -p quality/reports; npm run test:report'
                    '''
                }
            }
        }

        stage('Backend - Integration Tests') {
            when { expression { params.RUN_INTEGRATION_TESTS } }
            steps {
                dir('backend') {
                    sh '''
                        docker run --rm \\
                            --user "$(id -u):$(id -g)" \\
                            -e HOME=/tmp -e CI=true -e NODE_ENV=test \\
                            -v "$PWD:/app" -w /app "$NODE_IMAGE" \\
                            sh -ec 'mkdir -p quality/reports; npm run test:integration:report'
                    '''
                }
            }
        }

        stage('Frontend - Flutter Tests') {
            when { expression { params.RUN_FRONTEND_TESTS } }
            steps {
                dir('projectdevwebpart') {
                    sh '''
                        if [ -d test ] && [ -n "$(find test -type f -name '*_test.dart' -print -quit)" ]; then
                            docker build --target builder \\
                                --build-arg API_URL="$API_URL" \\
                                -t "bridgewear-flutter-ci:$IMAGE_TAG" .
                            docker run --rm -w /app "bridgewear-flutter-ci:$IMAGE_TAG" \\
                                sh -ec 'flutter --version; flutter pub get; flutter test'
                        else
                            echo 'No Flutter unit or widget tests found'
                        fi
                    '''
                }
            }
        }

        stage('Helm Validation') {
            steps {
                sh '''
                    helm lint "$HELM_CHART" \\
                        --set backend.image="$BACKEND_IMAGE" \\
                        --set-string backend.tag="$IMAGE_TAG" \\
                        --set backend.pullPolicy=IfNotPresent \\
                        --set frontend.image="$FRONTEND_IMAGE" \\
                        --set-string frontend.tag="$IMAGE_TAG" \\
                        --set frontend.pullPolicy=IfNotPresent
                    helm template "$HELM_RELEASE" "$HELM_CHART" \\
                        --namespace "$K8S_NAMESPACE" \\
                        --set backend.image="$BACKEND_IMAGE" \\
                        --set-string backend.tag="$IMAGE_TAG" \\
                        --set backend.pullPolicy=IfNotPresent \\
                        --set frontend.image="$FRONTEND_IMAGE" \\
                        --set-string frontend.tag="$IMAGE_TAG" \\
                        --set frontend.pullPolicy=IfNotPresent > rendered-ci.yaml
                '''
            }
        }

        stage('Docker Build - Backend') {
            steps {
                sh 'docker build -t "$BACKEND_IMAGE:$IMAGE_TAG" ./backend'
            }
        }

        stage('Docker Build - Frontend') {
            steps {
                sh '''
                    docker build --build-arg API_URL="$API_URL" \\
                        -t "$FRONTEND_IMAGE:$IMAGE_TAG" ./projectdevwebpart
                '''
            }
        }

        stage('Docker Hub - Push Images') {
            when { expression { params.PUSH_IMAGES } }
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-credentials', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_TOKEN')]) {
                    sh '''
                        set +x
                        export DOCKER_CONFIG=$(mktemp -d)
                        trap 'rm -rf "$DOCKER_CONFIG"' EXIT
                        printf '%s' "$DOCKER_TOKEN" | docker login -u "$DOCKER_USER" --password-stdin
                        docker push "$BACKEND_IMAGE:$IMAGE_TAG"
                        docker push "$FRONTEND_IMAGE:$IMAGE_TAG"
                        docker logout
                    '''
                }
            }
        }

        stage('Kubernetes - Pre Deployment Check') {
            when { expression { params.DEPLOY_TO_AWS } }
            steps {
                withCredentials([file(credentialsId: 'kubernetes-kubeconfig', variable: 'KUBECONFIG')]) {
                    sh '''
                        kubectl get pods -n "$K8S_NAMESPACE"
                        kubectl auth can-i patch deployments -n "$K8S_NAMESPACE"
                        kubectl auth can-i create secrets -n "$K8S_NAMESPACE"
                        kubectl auth can-i watch pods -n "$K8S_NAMESPACE"
                        helm status "$HELM_RELEASE" -n "$K8S_NAMESPACE"
                        kubectl get pvc mongodb-pvc -n "$K8S_NAMESPACE"
                        kubectl get deployments -n "$K8S_NAMESPACE" \\
                            -o custom-columns='NAME:.metadata.name,IMAGE:.spec.template.spec.containers[*].image'
                    '''
                }
            }
        }

        stage('Deploy to Kubernetes AWS') {
            when { expression { params.DEPLOY_TO_AWS } }
            steps {
                withCredentials([file(credentialsId: 'kubernetes-kubeconfig', variable: 'KUBECONFIG')]) {
                    sh '''
                        helm upgrade --install "$HELM_RELEASE" "$HELM_CHART" \\
                            --namespace "$K8S_NAMESPACE" \\
                            --set backend.image="$BACKEND_IMAGE" \\
                            --set-string backend.tag="$IMAGE_TAG" \\
                            --set backend.pullPolicy=IfNotPresent \\
                            --set frontend.image="$FRONTEND_IMAGE" \\
                            --set-string frontend.tag="$IMAGE_TAG" \\
                            --set frontend.pullPolicy=IfNotPresent \\
                            --set backend.secret.create=false \\
                            --set backend.secret.name=backend-secret \\
                            --set mongodb.persistence.create=false \\
                            --set mongodb.persistence.claimName=mongodb-pvc \\
                            --wait --timeout 10m --rollback-on-failure --history-max 10
                    '''
                }
            }
        }

        stage('Verify Deployment') {
            when { expression { params.DEPLOY_TO_AWS } }
            steps {
                withCredentials([file(credentialsId: 'kubernetes-kubeconfig', variable: 'KUBECONFIG')]) {
                    sh '''
                        kubectl rollout status deployment/backend -n "$K8S_NAMESPACE" --timeout=300s
                        kubectl rollout status deployment/frontend -n "$K8S_NAMESPACE" --timeout=300s
                        kubectl rollout status statefulset/mongodb -n "$K8S_NAMESPACE" --timeout=300s
                        ACTUAL_BACKEND=$(kubectl get deployment backend -n "$K8S_NAMESPACE" -o jsonpath='{.spec.template.spec.containers[0].image}')
                        ACTUAL_FRONTEND=$(kubectl get deployment frontend -n "$K8S_NAMESPACE" -o jsonpath='{.spec.template.spec.containers[0].image}')
                        test "$ACTUAL_BACKEND" = "$BACKEND_IMAGE:$IMAGE_TAG"
                        test "$ACTUAL_FRONTEND" = "$FRONTEND_IMAGE:$IMAGE_TAG"
                        kubectl get pods -n "$K8S_NAMESPACE" -o wide
                        kubectl get services -n "$K8S_NAMESPACE"
                        kubectl get pvc -n "$K8S_NAMESPACE"
                        helm list -n "$K8S_NAMESPACE"
                        helm history "$HELM_RELEASE" -n "$K8S_NAMESPACE"
                        echo 'DEPLOYMENT VERIFICATION SUCCESS'
                    '''
                }
            }
        }
    }

    post {
        always {
            archiveArtifacts(artifacts: 'backend/quality/reports/unit-results.json,backend/quality/reports/integration-results.json,backend/coverage/**/*', allowEmptyArchive: true)
            sh 'docker system df || true; df -h'
            script {
                echo "Build: ${env.BUILD_NUMBER}"
                echo "Image tag: ${env.IMAGE_TAG}"
                echo "Unit tests: ${params.RUN_UNIT_TESTS}"
                echo "Integration tests: ${params.RUN_INTEGRATION_TESTS}"
                echo "Frontend tests: ${params.RUN_FRONTEND_TESTS}"
                echo "Docker push: ${params.PUSH_IMAGES}"
                echo "AWS deployment: ${params.DEPLOY_TO_AWS}"
                echo "Lab mode: ${params.LAB_MODE}"
            }
        }
        success {
            echo 'BRIDGEWEAR PIPELINE SUCCESS'
            script {
                if (params.DEPLOY_TO_AWS) {
                    echo 'Application deployed to Kubernetes AWS'
                }
                if (params.LAB_MODE) {
                    echo 'Laboratory validation only - not production approval'
                }
            }
        }
        failure { echo 'BRIDGEWEAR PIPELINE FAILED - Check failed stage logs' }
        aborted { echo 'BRIDGEWEAR PIPELINE ABORTED' }
    }
}
