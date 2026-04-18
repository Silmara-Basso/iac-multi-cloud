# Databricks Cluster Deploy with Terraform for Distributed Processing

variable "cluster_name" {
  description = "Cluster name."
  type        = string
  default     = "Lab2 Cluster"
}

variable "cluster_autotermination_minutes" {
  description = "How many minutes before it automatically shuts down due to inactivity."
  type        = number
  default     = 60
}

variable "cluster_num_workers" {
  description = "Number of workers."
  type        = number
  default     = 1
}

# Creates the cluster with the fewest resources allowed
data "databricks_node_type" "smallest" {
  local_disk = true
}

# Use the latest Databricks Runtime
# Long Term Support (LTS) version.
data "databricks_spark_version" "latest_lts" {
  long_term_support = true
}

resource "databricks_cluster" "lab2_cluster" {
  cluster_name            = var.cluster_name
  node_type_id            = data.databricks_node_type.smallest.id
  spark_version           = data.databricks_spark_version.latest_lts.id
  autotermination_minutes = var.cluster_autotermination_minutes
  num_workers             = var.cluster_num_workers
}

output "cluster_url" {
 value = databricks_cluster.lab2_cluster.url
}
