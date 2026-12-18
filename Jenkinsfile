pipeline {
  agent { docker { image 'golang:1.27' } }
  stages {
    stage('build') {
      steps {
        sh 'export PATH="$(go env GOPATH)/bin:$PATH"; env -u GOOS -u GOARCH go run github.com/contrast-security-oss/contrast-go-installer@latest latest; contrast-go build -o go-test-bench ./cmd/std'
      }
    }
  }
}
