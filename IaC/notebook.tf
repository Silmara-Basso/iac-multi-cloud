# Databricks Cluster Deploy with Terraform for Distributed Processing

# Get details about the user
data "databricks_current_user" "me" {}

variable "notebook_subdirectory" {
  description = "Name for the directory where the notebook will be stored."
  type        = string
  default     = "LabDatabricks"
}

variable "notebook_filename" {
  description = "Notebook name."
  type        = string
}

variable "notebook_language" {
  description = "Notebook programming language."
  type        = string
}

resource "databricks_notebook" "lab2_notebook" {
  path     = "${data.databricks_current_user.me.home}/${var.notebook_subdirectory}/${var.notebook_filename}"
  language = var.notebook_language
  source   = "./${var.notebook_filename}"
}

output "notebook_url" {
 value = databricks_notebook.lab2_notebook.url
}
