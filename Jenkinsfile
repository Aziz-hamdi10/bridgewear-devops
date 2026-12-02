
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
        // 1. CHECKOUT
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
        // 2. CHECK TOOLS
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

                    if (params.DEPLOY_TO_AWS &&
                        (!params.RUN_UNIT_TESTS ||
                         !params.RUN_INTEGRATION_TESTS ||
                         !params.RUN_FRONTEND_TESTS)) {
                        error('AWS deployment requires all test options to be enabled')
                    }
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

                            FLUTTER_IMAGE=$(awk '
                                toupper($1) == "FROM" &&
                                tolower($2) ~ /flutter/ {
                                    print $2
                                    exit
                                }
                            ' Dockerfile)

                            if [ -z "$FLUTTER_IMAGE" ]; then
                                echo "Unable to detect Flutter SDK image"
                                exit 1
                            fi

                            echo "Flutter SDK image: $FLUTTER_IMAGE"

                            docker run --rm \
                                -v "$PWD:/app" \
                                -w /app \
                                "$FLUTTER_IMAGE" \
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
        // 7. HELM VALIDATION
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
        // 8. BUILD BACKEND IMAGE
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
        // 9. BUILD FRONTEND IMAGE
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
        // 10. PUSH DOCKER IMAGES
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
        // 11. DEPLOY TO KUBERNETES AWS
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
        // 12. VERIFY DEPLOYMENT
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

                        kubectl get pods -n "$K8S_NAMESPACE" -o wide

                        kubectl get services -n "$K8S_NAMESPACE"

                        helm list -n "$K8S_NAMESPACE"

                        helm history "$HELM_RELEASE" \
                            -n "$K8S_NAMESPACE"

                        echo "Deployment verification completed"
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
                echo "Unit tests enabled: ${params.RUN_UNIT_TESTS}"
                echo "Integration tests enabled: ${params.RUN_INTEGRATION_TESTS}"
                echo "Frontend tests enabled: ${params.RUN_FRONTEND_TESTS}"
                echo "Docker push enabled: ${params.PUSH_IMAGES}"
                echo "AWS deployment enabled: ${params.DEPLOY_TO_AWS}"
            }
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
