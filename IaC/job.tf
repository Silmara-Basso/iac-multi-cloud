# Databricks Cluster Deploy with Terraform for Distributed Processing

variable "job_name" {
  description = "Job name."
  type        = string
  default     = "Lab2 Job"
}

variable "task_key" {
  description = "Task name."
  type        = string
  default     = "lab2_t1_task"
}

resource "databricks_job" "lab2_job" {
  
  name = var.job_name
  
  task {
    task_key = var.task_key
    existing_cluster_id = databricks_cluster.lab2_cluster.cluster_id
    
    notebook_task {
      notebook_path = databricks_notebook.lab2_notebook.path
    }
  }
  
  email_notifications {
    on_success = [ data.databricks_current_user.me.user_name ]
    on_failure = [ data.databricks_current_user.me.user_name ]
  }
}

output "job_url" {
  value = databricks_job.lab2_job.url
}
