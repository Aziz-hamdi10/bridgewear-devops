
pipeline {

    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
        timeout(time: 60, unit: 'MINUTES')
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    parameters {
        booleanParam(
            name: 'DEPLOY_TO_AWS',
            defaultValue: false,
            description: 'Deploy application to Kubernetes AWS'
        )
    }

    environment {

        DOCKERHUB_USER = 'azizhamdii'

        BACKEND_IMAGE = 'azizhamdii/bridgewear-backend'
        FRONTEND_IMAGE = 'azizhamdii/bridgewear-frontend'

        K8S_NAMESPACE = 'bridgewear'
        HELM_RELEASE = 'bridgewear'
        HELM_CHART = 'helm/bridgewear'

        API_URL = '/api'
    }

    stages {

        stage('Checkout') {
            steps {

                checkout scm

                script {
                    env.IMAGE_TAG = "${env.BUILD_NUMBER}-${sh(
                        script: 'git rev-parse --short HEAD',
                        returnStdout: true
                    ).trim()}"
                }

                sh '''
                    echo "Image tag: $IMAGE_TAG"
                    git log -1 --oneline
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
                    docker system df
                '''
            }
        }

        stage('Backend - Unit Tests') {
            steps {

                dir('backend') {

                    sh '''
                        docker run --rm \
                            --user "$(id -u):$(id -g)" \
                            -e HOME=/tmp \
                            -e CI=true \
                            -e NODE_ENV=test \
                            -v "$PWD:/app" \
                            -w /app \
                            node:22-bookworm \
                            sh -ec '
                                mkdir -p quality/reports
                                npm ci --include=dev
                                npm run test:report
                            '
                    '''
                }
            }
        }

        stage('Backend - Integration Tests') {
            steps {

                dir('backend') {

                    sh '''
                        docker run --rm \
                            --user "$(id -u):$(id -g)" \
                            -e HOME=/tmp \
                            -e CI=true \
                            -e NODE_ENV=test \
                            -v "$PWD:/app" \
                            -w /app \
                            node:22-bookworm \
                            sh -ec '
                                mkdir -p quality/reports
                                npm run test:integration:report
                            '
                    '''
                }
            }
        }

        stage('Helm Validation') {
            steps {

                sh '''
                    helm lint "$HELM_CHART" \
                        --set backend.image="$BACKEND_IMAGE" \
                        --set-string backend.tag="$IMAGE_TAG" \
                        --set backend.pullPolicy=IfNotPresent \
                        --set frontend.image="$FRONTEND_IMAGE" \
                        --set-string frontend.tag="$IMAGE_TAG" \
                        --set frontend.pullPolicy=IfNotPresent

                    helm template "$HELM_RELEASE" "$HELM_CHART" \
                        --namespace "$K8S_NAMESPACE" \
                        --set backend.image="$BACKEND_IMAGE" \
                        --set-string backend.tag="$IMAGE_TAG" \
                        --set backend.pullPolicy=IfNotPresent \
                        --set frontend.image="$FRONTEND_IMAGE" \
                        --set-string frontend.tag="$IMAGE_TAG" \
                        --set frontend.pullPolicy=IfNotPresent \
                        > rendered-ci.yaml
                '''
            }
        }

        stage('Docker Build - Backend') {
            steps {

                sh '''
                    docker build \
                        -t "$BACKEND_IMAGE:$IMAGE_TAG" \
                        ./backend
                '''
            }
        }

        stage('Docker Build - Frontend') {
            steps {

                sh '''
                    docker build \
                        --build-arg API_URL="$API_URL" \
                        -t "$FRONTEND_IMAGE:$IMAGE_TAG" \
                        ./projectdevwebpart
                '''
            }
        }

        stage('Docker Hub - Push Images') {
            steps {

                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_TOKEN'
                    )
                ]) {

                    sh '''
                        set +x

                        export DOCKER_CONFIG=$(mktemp -d)

                        trap 'rm -rf "$DOCKER_CONFIG"' EXIT

                        printf '%s' "$DOCKER_TOKEN" | docker login \
                            -u "$DOCKER_USER" \
                            --password-stdin

                        docker push "$BACKEND_IMAGE:$IMAGE_TAG"

                        docker push "$FRONTEND_IMAGE:$IMAGE_TAG"

                        docker logout
                    '''
                }
            }
        }

        stage('Deploy to Kubernetes AWS') {

            when {
                expression {
                    return params.DEPLOY_TO_AWS
                }
            }

            steps {

                withCredentials([
                    file(
                        credentialsId: 'kubernetes-kubeconfig',
                        variable: 'KUBECONFIG'
                    )
                ]) {

                    sh '''
                        helm upgrade --install \
                            "$HELM_RELEASE" "$HELM_CHART" \
                            --namespace "$K8S_NAMESPACE" \
                            --set backend.image="$BACKEND_IMAGE" \
                            --set-string backend.tag="$IMAGE_TAG" \
                            --set backend.pullPolicy=IfNotPresent \
                            --set frontend.image="$FRONTEND_IMAGE" \
                            --set-string frontend.tag="$IMAGE_TAG" \
                            --set frontend.pullPolicy=IfNotPresent \
                            --wait \
                            --timeout 10m \
                            --rollback-on-failure
                    '''
                }
            }
        }

        stage('Verify Deployment') {

            when {
                expression {
                    return params.DEPLOY_TO_AWS
                }
            }

            steps {

                withCredentials([
                    file(
                        credentialsId: 'kubernetes-kubeconfig',
                        variable: 'KUBECONFIG'
                    )
                ]) {

                    sh '''
                        kubectl rollout status deployment/backend \
                            -n "$K8S_NAMESPACE" \
                            --timeout=300s

                        kubectl rollout status deployment/frontend \
                            -n "$K8S_NAMESPACE" \
                            --timeout=300s

                        kubectl get pods -n "$K8S_NAMESPACE"

                        kubectl get services -n "$K8S_NAMESPACE"

                        helm list -n "$K8S_NAMESPACE"

                        helm history "$HELM_RELEASE" \
                            -n "$K8S_NAMESPACE"
                    '''
                }
            }
        }
    }

    post {

        always {

            archiveArtifacts(
                artifacts: 'backend/quality/reports/unit-results.json,backend/quality/reports/integration-results.json,backend/coverage/**/*',
                allowEmptyArchive: true
            )

            sh '''
                echo "Docker disk usage:"
                docker system df || true
            '''
        }

        success {
            echo 'BRIDGEWEAR PIPELINE SUCCESS'
        }

        failure {
            echo 'BRIDGEWEAR PIPELINE FAILED'
        }
    }
}
