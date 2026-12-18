pipeline {
  agent { docker { image 'golang:1.27' } }
  stages {
    stage('build') {
      steps {
        sh 'go build -o go-test-bench ./cmd/std'
      }
    }
  }
}
