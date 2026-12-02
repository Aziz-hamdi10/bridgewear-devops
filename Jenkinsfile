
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

        // ==========================================
        // 1. CHECKOUT SOURCE CODE
        // ==========================================

        stage('Checkout') {
            steps {

                checkout scm

                script {
                    def gitCommit = sh(
                        script: 'git rev-parse --short HEAD',
                        returnStdout: true
                    ).trim()

                    env.IMAGE_TAG = "${env.BUILD_NUMBER}-${gitCommit}"
                }

                sh '''
                    echo "================================"
                    echo "Git commit:"
                    git log -1 --oneline
                    echo "Docker image tag: $IMAGE_TAG"
                    echo "================================"
                '''
            }
        }

        // ==========================================
        // 2. CHECK INSTALLED TOOLS
        // ==========================================

        stage('Check Tools') {
            steps {
                sh '''
                    git --version
                    docker --version
                    kubectl version --client
                    helm version

                    echo "Available disk space:"
                    df -h

                    echo "Docker disk usage:"
                    docker system df
                '''
            }
        }

        // ==========================================
        // 3. BACKEND UNIT TESTS
        // ==========================================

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

        // ==========================================
        // 4. BACKEND INTEGRATION TESTS
        // ==========================================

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

        // ==========================================
        // 5. HELM CHART VALIDATION
        // ==========================================

        stage('Helm Validation') {
            steps {

                sh '''
                    echo "Validating Helm chart..."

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

                    echo "Helm validation completed"
                '''
            }
        }

        // ==========================================
        // 6. BUILD BACKEND DOCKER IMAGE
        // ==========================================

        stage('Docker Build - Backend') {
            steps {

                sh '''
                    echo "Building backend image..."

                    docker build \
                        -t "$BACKEND_IMAGE:$IMAGE_TAG" \
                        ./backend

                    echo "Backend image created:"
                    echo "$BACKEND_IMAGE:$IMAGE_TAG"
                '''
            }
        }

        // ==========================================
        // 7. BUILD FRONTEND DOCKER IMAGE
        // ==========================================

        stage('Docker Build - Frontend') {
            steps {

                sh '''
                    echo "Building frontend image..."

                    docker build \
                        --build-arg API_URL="$API_URL" \
                        -t "$FRONTEND_IMAGE:$IMAGE_TAG" \
                        ./projectdevwebpart

                    echo "Frontend image created:"
                    echo "$FRONTEND_IMAGE:$IMAGE_TAG"
                '''
            }
        }

        // ==========================================
        // 8. PUSH IMAGES TO DOCKER HUB
        // ==========================================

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

                        echo "Pushing backend image..."
                        docker push "$BACKEND_IMAGE:$IMAGE_TAG"

                        echo "Pushing frontend image..."
                        docker push "$FRONTEND_IMAGE:$IMAGE_TAG"

                        docker logout

                        echo "Docker Hub push completed"
                    '''
                }
            }
        }

        // ==========================================
        // 9. DEPLOY TO KUBERNETES AWS
        // ==========================================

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
                        echo "Deploying Bridgewear to AWS..."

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

                        echo "Helm deployment completed"
                    '''
                }
            }
        }

        // ==========================================
        // 10. VERIFY KUBERNETES DEPLOYMENT
        // ==========================================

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
                        echo "Checking backend rollout..."

                        kubectl rollout status deployment/backend \
                            -n "$K8S_NAMESPACE" \
                            --timeout=300s

                        echo "Checking frontend rollout..."

                        kubectl rollout status deployment/frontend \
                            -n "$K8S_NAMESPACE" \
                            --timeout=300s

                        echo "Checking Kubernetes pods..."

                        kubectl get pods -n "$K8S_NAMESPACE" -o wide

                        echo "Checking Kubernetes services..."

                        kubectl get services -n "$K8S_NAMESPACE"

                        echo "Checking Helm release..."

                        helm list -n "$K8S_NAMESPACE"

                        echo "Checking Helm history..."

                        helm history "$HELM_RELEASE" \
                            -n "$K8S_NAMESPACE"

                        echo "Deployment verification completed"
                    '''
                }
            }
        }
    }

    // ==============================================
    // POST BUILD ACTIONS
    // ==============================================

    post {

        always {

            archiveArtifacts(
                artifacts: 'backend/quality/reports/unit-results.json,backend/quality/reports/integration-results.json,backend/coverage/**/*',
                allowEmptyArchive: true
            )

            sh '''
                echo "================================"
                echo "Final Docker disk usage:"
                docker system df || true

                echo "Available disk space:"
                df -h
                echo "================================"
            '''
        }

        success {
            echo '================================'
            echo 'BRIDGEWEAR PIPELINE SUCCESS'
            echo '================================'
        }

        failure {
            echo '================================'
            echo 'BRIDGEWEAR PIPELINE FAILED'
            echo 'Check the failed stage logs'
            echo '================================'
        }

        aborted {
            echo 'BRIDGEWEAR PIPELINE ABORTED'
        }
    }
}
