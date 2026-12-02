
pipeline {

    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
        timeout(time: 60, unit: 'MINUTES')
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    // ==========================================
    // PIPELINE PARAMETERS
    // ==========================================

    parameters {

        booleanParam(
            name: 'RUN_UNIT_TESTS',
            defaultValue: true,
            description: 'Run backend unit tests'
        )

        booleanParam(
            name: 'RUN_INTEGRATION_TESTS',
            defaultValue: true,
            description: 'Run backend integration tests'
        )

        booleanParam(
            name: 'RUN_FRONTEND_TESTS',
            defaultValue: true,
            description: 'Run Flutter frontend tests'
        )

        booleanParam(
            name: 'PUSH_IMAGES',
            defaultValue: true,
            description: 'Push Docker images to Docker Hub'
        )

        booleanParam(
            name: 'DEPLOY_TO_AWS',
            defaultValue: false,
            description: 'Deploy application to Kubernetes AWS'
        )

        booleanParam(
            name: 'LAB_MODE',
            defaultValue: false,
            description: 'Allow deployment to restricted laboratory environment'
        )
    }

    // ==========================================
    // ENVIRONMENT VARIABLES
    // ==========================================

    environment {

        DOCKERHUB_USER = 'azizhamdii'

        BACKEND_IMAGE = 'azizhamdii/bridgewear-backend'
        FRONTEND_IMAGE = 'azizhamdii/bridgewear-frontend'

        K8S_NAMESPACE = 'bridgewear'
        HELM_RELEASE = 'bridgewear'
        HELM_CHART = 'helm/bridgewear'

        API_URL = '/api'

        NODE_IMAGE = 'node:22-bookworm'
    }

    stages {

        // ==========================================
        // 1. CHECKOUT SOURCE CODE
        // ==========================================

        stage('Checkout') {

            steps {

                deleteDir()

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
        // 2. CHECK TOOLS AND PARAMETERS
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

                script {

                    if (params.DEPLOY_TO_AWS && !params.PUSH_IMAGES) {
                        error('Deployment requires PUSH_IMAGES=true')
                    }

                    if (params.DEPLOY_TO_AWS && !params.LAB_MODE) {

                        if (!params.RUN_UNIT_TESTS ||
                            !params.RUN_INTEGRATION_TESTS ||
                            !params.RUN_FRONTEND_TESTS) {

                            error('Deployment requires all tests to be enabled')
                        }
                    }

                    if (params.LAB_MODE) {
                        echo '================================'
                        echo 'WARNING: LAB MODE ENABLED'
                        echo 'Use synthetic data and restricted network access'
                        echo 'Skipped tests do not validate application security'
                        echo '================================'
                    }

                    echo "Unit tests: ${params.RUN_UNIT_TESTS}"
                    echo "Integration tests: ${params.RUN_INTEGRATION_TESTS}"
                    echo "Frontend tests: ${params.RUN_FRONTEND_TESTS}"
                    echo "Docker push: ${params.PUSH_IMAGES}"
                    echo "AWS deployment: ${params.DEPLOY_TO_AWS}"
                    echo "Lab mode: ${params.LAB_MODE}"
                }
            }
        }

        // ==========================================
        // 3. INSTALL BACKEND DEPENDENCIES
        // ==========================================

        stage('Backend - Install Dependencies') {

            when {
                expression {
                    return params.RUN_UNIT_TESTS ||
                           params.RUN_INTEGRATION_TESTS
                }
            }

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
                            "$NODE_IMAGE" \
                            sh -ec '
                                mkdir -p quality/reports
                                npm ci --include=dev
                            '
                    '''
                }
            }
        }

        // ==========================================
        // 4. BACKEND UNIT TESTS
        // ==========================================

        stage('Backend - Unit Tests') {

            when {
                expression {
                    return params.RUN_UNIT_TESTS
                }
            }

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
                            "$NODE_IMAGE" \
                            sh -ec '
                                mkdir -p quality/reports
                                npm run test:report
                            '
                    '''
                }
            }
        }

        // ==========================================
        // 5. BACKEND INTEGRATION TESTS
        // ==========================================

        stage('Backend - Integration Tests') {

            when {
                expression {
                    return params.RUN_INTEGRATION_TESTS
                }
            }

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
                            "$NODE_IMAGE" \
                            sh -ec '
                                mkdir -p quality/reports
                                npm run test:integration:report
                            '
                    '''
                }
            }
        }

        // ==========================================
        // 6. FRONTEND FLUTTER TESTS
        // ==========================================

        stage('Frontend - Flutter Tests') {

            when {
                expression {
                    return params.RUN_FRONTEND_TESTS
                }
            }

            steps {

                dir('projectdevwebpart') {

                    sh '''
                        echo "Checking Flutter test files..."

                        if [ -d test ] && \
                           [ -n "$(find test -type f -name '*_test.dart' -print -quit)" ]; then

                            echo "Flutter tests detected"

                            docker build \
                                --target builder \
                                --build-arg API_URL="$API_URL" \
                                -t "bridgewear-flutter-ci:$IMAGE_TAG" \
                                .

                            docker run --rm \
                                -w /app \
                                "bridgewear-flutter-ci:$IMAGE_TAG" \
                                sh -ec '
                                    flutter --version
                                    flutter pub get
                                    flutter test
                                '

                        else

                            echo "No Flutter unit or widget tests found"
                            echo "Frontend tests are not applicable"

                        fi
                    '''
                }
            }
        }

        // ==========================================
        // 7. HELM CHART VALIDATION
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
        // 8. BUILD BACKEND DOCKER IMAGE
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
        // 9. BUILD FRONTEND DOCKER IMAGE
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
        // 10. PUSH IMAGES TO DOCKER HUB
        // ==========================================

        stage('Docker Hub - Push Images') {

            when {
                expression {
                    return params.PUSH_IMAGES
                }
            }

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
        // 11. KUBERNETES PRE-DEPLOYMENT CHECK
        // ==========================================

        stage('Kubernetes - Pre Deployment Check') {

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
                        echo "Checking Kubernetes connection..."

                        kubectl get pods -n "$K8S_NAMESPACE"

                        echo "Checking deployment permissions..."

                        kubectl auth can-i patch deployments \
                            -n "$K8S_NAMESPACE"

                        kubectl auth can-i create secrets \
                            -n "$K8S_NAMESPACE"

                        kubectl auth can-i watch pods \
                            -n "$K8S_NAMESPACE"

                        echo "Checking existing Helm release..."

                        helm status "$HELM_RELEASE" \
                            -n "$K8S_NAMESPACE"

                        echo "Checking persistent storage..."

                        kubectl get pvc mongodb-pvc \
                            -n "$K8S_NAMESPACE"

                        echo "Checking current application images..."

                        kubectl get deployments \
                            -n "$K8S_NAMESPACE" \
                            -o custom-columns='NAME:.metadata.name,IMAGE:.spec.template.spec.containers[*].image'
                    '''
                }
            }
        }

        // ==========================================
        // 12. DEPLOY TO KUBERNETES AWS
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
                        echo "================================"
                        echo "Deploying Bridgewear to AWS"
                        echo "Backend: $BACKEND_IMAGE:$IMAGE_TAG"
                        echo "Frontend: $FRONTEND_IMAGE:$IMAGE_TAG"
                        echo "================================"

                        helm upgrade --install \
                            "$HELM_RELEASE" "$HELM_CHART" \
                            --namespace "$K8S_NAMESPACE" \
                            --set backend.image="$BACKEND_IMAGE" \
                            --set-string backend.tag="$IMAGE_TAG" \
                            --set backend.pullPolicy=IfNotPresent \
                            --set frontend.image="$FRONTEND_IMAGE" \
                            --set-string frontend.tag="$IMAGE_TAG" \
                            --set frontend.pullPolicy=IfNotPresent \
                            --set backend.secret.create=false \
                            --set backend.secret.name=backend-secret \
                            --set mongodb.persistence.create=false \
                            --set mongodb.persistence.claimName=mongodb-pvc \
                            --wait \
                            --timeout 10m \
                            --rollback-on-failure \
                            --history-max 10

                        echo "Helm deployment completed"
                    '''
                }
            }
        }

        // ==========================================
        // 13. VERIFY KUBERNETES DEPLOYMENT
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

                        echo "Checking MongoDB..."

                        kubectl rollout status statefulset/mongodb \
                            -n "$K8S_NAMESPACE" \
                            --timeout=300s

                        echo "Checking deployed images..."

                        ACTUAL_BACKEND=$(kubectl get deployment backend \
                            -n "$K8S_NAMESPACE" \
                            -o jsonpath='{.spec.template.spec.containers[0].image}')

                        ACTUAL_FRONTEND=$(kubectl get deployment frontend \
                            -n "$K8S_NAMESPACE" \
                            -o jsonpath='{.spec.template.spec.containers[0].image}')

                        test "$ACTUAL_BACKEND" = "$BACKEND_IMAGE:$IMAGE_TAG"
                        test "$ACTUAL_FRONTEND" = "$FRONTEND_IMAGE:$IMAGE_TAG"

                        echo "Backend image verified: $ACTUAL_BACKEND"
                        echo "Frontend image verified: $ACTUAL_FRONTEND"

                        echo "Checking Kubernetes pods..."

                        kubectl get pods \
                            -n "$K8S_NAMESPACE" \
                            -o wide

                        echo "Checking Kubernetes services..."

                        kubectl get services \
                            -n "$K8S_NAMESPACE"

                        echo "Checking persistent storage..."

                        kubectl get pvc \
                            -n "$K8S_NAMESPACE"

                        echo "Checking Helm release..."

                        helm list \
                            -n "$K8S_NAMESPACE"

                        helm history "$HELM_RELEASE" \
                            -n "$K8S_NAMESPACE"

                        echo "================================"
                        echo "DEPLOYMENT VERIFICATION SUCCESS"
                        echo "================================"
                    '''
                }
            }
        }
    }

    // ==========================================
    // POST BUILD ACTIONS
    // ==========================================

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

            script {

                echo "================================"
                echo "PIPELINE SUMMARY"
                echo "================================"
                echo "Build number: ${env.BUILD_NUMBER}"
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

            echo '================================'
            echo 'BRIDGEWEAR PIPELINE SUCCESS'
            echo '================================'

            script {

                if (params.DEPLOY_TO_AWS) {
                    echo 'Application deployed successfully to Kubernetes AWS'
                }

                if (params.LAB_MODE) {
                    echo 'Laboratory validation only - not production approval'
                }
            }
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
