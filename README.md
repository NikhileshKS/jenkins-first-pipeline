# jenkins-first-pipeline

# Jenkins First CI/CD Pipeline

A sample web application demonstrating CI/CD automation
using GitHub and Jenkins on Windows.

## Technologies

- HTML
- CSS
- PowerShell
- Jenkins
- GitHub

## Project Structure

- app/index.html
- tests/Test-App.ps1
- Jenkinsfile

## Pipeline Stages

1. Checkout: Download source from GitHub.
2. Build: Validate and copy the HTML application.
3. Test: Run automated PowerShell tests.
4. Archive: Save the build artifact.

## How to Run

Open the application file:

app/index.html

Run tests from the repository root:

powershell -ExecutionPolicy Bypass -File tests/Test-App.ps1

## CI/CD

Jenkins retrieves the GitHub repository,
builds the application, runs tests and archives
the output in the Jenkins build.
