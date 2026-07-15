# Introduction 
This Terraform Project for digital provides the building blocks for creating the infrastructure in AWS as code for digital home and some of the other closely related LOB. We are utilizing Terraform Cloud where this project's respective workspaces are configured.
## About Terraform
Terraform is a tool for building, changing, and versioning infrastructure safely and efficiently. Terraform can manage existing and popular service providers as well as custom in-house solutions.

The key features of Terraform are:

- **Infrastructure as Code**: Infrastructure is described using a high-level configuration syntax. This allows a blueprint of your datacenter to be versioned and treated as you would any other code. Additionally, infrastructure can be shared and re-used.

- **Execution Plans**: Terraform has a "planning" step where it generates an execution plan. The execution plan shows what Terraform will do when you call apply. This lets you avoid any surprises when Terraform manipulates infrastructure.

- **Resource Graph**: Terraform builds a graph of all your resources, and parallelizes the creation and modification of any non-dependent resources. Because of this, Terraform builds infrastructure as efficiently as possible, and operators get insight into dependencies in their infrastructure.

- **Change Automation**: Complex changesets can be applied to your infrastructure with minimal human interaction. With the previously mentioned execution plan and resource graph, you know exactly what Terraform will change and in what order, avoiding many possible human errors.

For more information, refer to the [What is Terraform?](https://www.terraform.io/intro) page on the Terraform website.
# Pre-requisite: Getting Started with Terraform
## Learn the basics of Terraform
Official Documentation is available on the [Terraform website](https://www.terraform.io):

- [Introduction](https://www.terraform.io/intro)
- [Documentation](https://www.terraform.io/docs)

If you're new to Terraform and want to get started creating infrastructure, please check out our [Getting Started guides](https://learn.hashicorp.com/terraform#getting-started) on HashiCorp's learning platform. There are also [additional guides](https://learn.hashicorp.com/terraform#operations-and-development) to continue your learning.

## Learn the basics of Terraform Cloud
Official documentation is available [here](https://developer.hashicorp.com/terraform/tutorials/cloud-get-started)

## Get access to NRG Terraform Cloud and project specific workspace
- Please work with Platform Engineering and CCOE team to get access to the NRG's Terraform Cloud by submitting a GTask in SNOW for the CCOE team.
## Local Installation of tools
### Required tools
- Install Terraform CLI from the [official Terraform site](https://www.terraform.io/downloads) and set it in your system path. Follow the instructions for your respective OS.

### Recommended tools for development
Following tools are highly recommended for getting started with local development of Terraform.
- Microsoft Visual Studio Code : download and install from [here](https://code.visualstudio.com/download)
- Terraform Extension for Visual Studio Code : download from [here](https://marketplace.visualstudio.com/items?itemName=HashiCorp.terraform)
- TFLint (A Linter for terraform) : download and learn about it from [here](https://github.com/terraform-linters/tflint)
- TFSec (A Static analysis tool for security issues or misconfigurations): download and learn about it from [here](https://github.com/aquasecurity/tfsec)
# Developing with Terraform
## git branching
- The main branching strategy being followed by this project is trunk based (also known as master based or mainline based) development which means changes from feature branches can only be applied from the master branch once they are merged to the master branch.
- Pull requests are required to merge your feature branch changes to the master branch and direct pushes to the master branch are prohibited.
- Pull requests should ideally be peer reviewed by another terraform developer before being merged.
- Following is the recommended branch naming strategy:
  - All branch names should begin with a folder name of `features/` and should only use small letters and dashes 
  - For project specific code changes: `features/<project name>/<env name>/<team name>/<short desc of your change>`
    - Some examples: 
        - `features/de-canada/dev/devops/fix-cognito-lamdba-trigger-issue`
        - `features/de-canada/dev/platform/sync-rds-changes`
        - `feaures/ccaas/dev/platform/alb-changes`
## Local development steps
- Log in to Terraform Cloud via the CLI
    - Run `terraform login` and follow the prompts to get an API token for Terraform to use.
        - Note: NRG's Terraform cloud utilizes SSO for login, and you need to provide the organization name of `nrg-digital` when prompted.
- Clone this repository: `git clone https://digital-it-apps@dev.azure.com/digital-it-apps/Digital-IT-Projects/_git/nrg-aws-infra`
- Checkout and switch to the appropriate branch and open the project in VS Code.
- Make the local changes in the approprite project env specific folder that corresponds to the respective terraform cloud workspace.
- Make sure the code is appropriately formatted by using `terraform fmt` in the specific project specific workspace except in the shared workspaces such as `nrg-aws-automation\terraform\aws-service-accounts` or any workspaces that is not owned by your team. 
    - Example: 
        ```
        cd nrg-aws-automation\terraform\de-canada\dev
        terraform fmt
        ```
- Would highly recommend the following additional steps in your project workspace before committing and pushing the code 
    - to catch syntax errors or obvious semantic errors.
        - Run `terrraform init` to initialize your project specific provider details.
        - Run `terraform validate` to validate the changes.
    - to catch linting issues to ensure adherence to best practices
        - Run `tflint` to check for validate against best practices or find usage of dead code.
    - to catch possible security misconfigurations
        - Run `tfsec .` to check for potential security risks.
- Commit these additional files if they were generated or being utilized in your project workspace. 
    - `.terraform.lock.hcl`: generated by using terraform init
    - `.tflint.hcl` : created for maintaing the specific compatible versions of tflint providers or plugins.

## Terraform workspace organization
- All linked terraform cloud workspaces are categorized as follows under the root folder of `nrg-aws-automation\terraform\`
    - `aws-service-accounts`: 
        - Desc: All account + environment specific service account creation and policies are maintained here
        - Contributer: Digital Platform Engineering Teams
        - PR Approver: CCOE
        - Terraform Applier: CCOE, Digital Platform Admins
    - `infrastructure\<workspace names by aws account/project>`:
        - Desc: All account specific core network infrastructure is maintained here
        - Contributer: Cloud Ops Team
        - PR Approver: CCOE/Cloud Ops
        - Terraform Applier: Cloud Ops
    - `<aws account/project>`:
        - Desc: All AWS account or projects (mulitiple functionalities that may reside inside one aws account) that are developed by the Digital Platform Engineering Teams are maintained here.
        - Contributer: Digital Platform Engineering Teams, Digital DevOps Teams
        - PR Approver: Digital Platform Admins, Digital DevOps Teams
        - Terraform Applier: Digital Platform Admins
    - `modules\<module names>`:
        - Desc:These are common/global modules that are used by the different projects.
        - Contributer: Digital Platform Engineering Teams
        - PR Approver: Digital Platform Admins
        - Terraform Applier: Digital Platform Admins
    - `terraform-cloud-workspaces`:
        - Desc: All AWS account ids and its linked to the TFC is maintained here.
        - Contributer: CCOE
        - PR Approver: CCOE
        - Terraform Applier: CCOE       
## Terraform Development Conventions
- Please refer the below wiki for the conventions being followed.

# Terraform in NRG Wiki
Advanced scenarios and how to utilize this project effectively is documented here in this [wiki](https://dev.azure.com/digital-it-apps/Digital-IT-Projects/_wiki/wikis/Digital-IT-Projects.wiki/3292/Terraform-IAC)
- Note: This is WIP and subject to change.