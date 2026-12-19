# State encryption
variable "encryption_passphrase" {
  description = "Passphrase for state encryption"
  sensitive   = true
}

# OVH provider
variable "ovh_endpoint" {
  description = "OVH API endpoint"
}
variable "ovh_application_key" {
  description = "OVH application key"
  sensitive   = true
}
variable "ovh_application_secret" {
  description = "OVH application secret"
  sensitive   = true
}
variable "ovh_consumer_key" {
  description = "OVH consumer key"
  sensitive   = true
}
variable "ovh_project_id" {
  description = "OVH public cloud project ID"
}
variable "ovh_region" {
  description = "OVH public cloud region"
}

# Google Cloud provider
variable "gcp_project_id" {
  description = "GCP project ID"
}
variable "gcp_region" {
  description = "GCP region"
}

# Grafana provider
variable "grafana_url" {
  description = "Grafana URL"
}
variable "grafana_auth" {
  description = "Grafana API key"
  sensitive   = true
}
variable "grafana_sm_url" {
  description = "Grafana Synthetic Monitoring URL"
}
variable "grafana_sm_access_token" {
  description = "Grafana Synthetic Monitoring access token"
  sensitive   = true
}

# Kubernetes provider
variable "k8s_host" {
  description = "Kubernetes master host name"
}
variable "k8s_ca_cert" {
  description = "Kubernetes cluster CA certificate (base64-encoded PEM)"
}
variable "k8s_token" {
  description = "Kubernetes service account token"
  sensitive   = true
}

# DNS records
variable "dns_zone" {
  description = "DNS zone name"
}
variable "dns_records" {
  default = []
  type = list(object({
    name   = string
    ttl    = number
    type   = string
    target = string
  }))
  description = "DNS records"
}

# Storage
variable "storage_bucket_prefix" {
  description = "Storage buckets prefix"
}
variable "storage_bucket_names" {
  default     = []
  type        = list(string)
  description = "Storage bucket names (excluding prefix)"
}
variable "storage_bucket_options" {
  default = {}
  type = map(object({
    encryption = optional(object({
      algorithm = string
    }), {
      algorithm = "PLAINTEXT"
    })
    versioning = optional(object({
      status = string
    }), {
      status = "DISABLED"
    })
  }))
  description = "Storage bucket options (map of bucket name to options)"
}
variable "storage_bucket_rules" {
  default = {}
  type = map(list(object({
    id     = string
    status = string
    filter = optional(object({
      prefix = string
    }))
    expiration = optional(object({
      days = number
    }))
    transitions = optional(list(object({
      days          = number
      storage_class = string
    })))
    noncurrent_version_expiration = optional(object({
      noncurrent_days = number
    }))
  })))
  description = "Storage bucket lifecycle rules (map of bucket name to list of rules)"
}

# Web
variable "web_namespace" {
  description = "Web Kubernetes namespace"
}
variable "web_backups_openrc" {
  description = "OpenStack openrc file for backups"
  sensitive   = true
}
variable "web_backups_sa" {
  description = "Google Service Account JSON key for backups"
  sensitive   = true
}
variable "web_backups_s3_access_key_id" {
  description = "Amazon S3 Access Key ID"
  sensitive   = true
}
variable "web_backups_s3_secret_access_key" {
  description = "Amazon S3 Secret Access Key"
  sensitive   = true
}
variable "web_backups_mysql_username" {
  description = "MySQL username for backups"
}
variable "web_backups_mysql_password" {
  description = "MySQL password for backups"
  sensitive   = true
}
variable "web_collabora_enabled" {
  description = "Enable Collabora Online"
  type        = bool
}
variable "web_collabora_username" {
  description = "Collabora Online user name"
}
variable "web_collabora_password" {
  description = "Collabora Online user password"
  sensitive   = true
}
variable "web_collabora_version" {
  description = "Collabora Online Helm chart version"
}
variable "web_euro_office_enabled" {
  description = "Enable Euro-Office"
  type        = bool
}
variable "web_euro_office_jwt_secret" {
  description = "Euro-Office JWT secret"
  sensitive   = true
}
variable "web_karaplan_db_username" {
  description = "KaraPlan database user name"
}
variable "web_karaplan_db_password" {
  description = "KaraPlan database user password"
  sensitive   = true
}
variable "web_karaplan_google_oauth_clientid" {
  description = "KaraPlan Google OAuth 2.0 client ID"
}
variable "web_karaplan_google_oauth_clientsecret" {
  description = "KaraPlan Google OAuth 2.0 client secret"
  sensitive   = true
}
variable "web_karaplan_github_oauth_clientid" {
  description = "KaraPlan GitHub OAuth 2.0 client ID"
}
variable "web_karaplan_github_oauth_clientsecret" {
  description = "KaraPlan GitHub OAuth 2.0 client secret"
  sensitive   = true
}
variable "web_ldap_root_password" {
  description = "LDAP root password"
  sensitive   = true
}
variable "web_mailserver_dkim_private_key" {
  description = "DKIM private key (PEM-encoded)"
  sensitive   = true
}
variable "web_matomo_db_username" {
  description = "Matomo database username"
}
variable "web_matomo_db_password" {
  description = "Matomo database password"
  sensitive   = true
}
variable "web_matomo_salt" {
  description = "Matomo authentication salt"
  sensitive   = true
}
variable "web_mysql_root_password" {
  description = "MySQL root password"
  sensitive   = true
}
variable "web_nextcloud_db_username" {
  description = "Nextcloud database username"
}
variable "web_nextcloud_db_password" {
  description = "Nextcloud database password"
  sensitive   = true
}
variable "web_nextcloud_s3_access_key_id" {
  description = "Nextcloud S3 Access Key ID"
  sensitive   = true
}
variable "web_nextcloud_s3_secret_access_key" {
  description = "Nextcloud S3 Secret Access Key"
  sensitive   = true
}
variable "web_wordpress_db_username" {
  description = "Wordpress database username"
}
variable "web_wordpress_db_password" {
  description = "Wordpress database password"
  sensitive   = true
}
variable "web_wordpress_auth_key" {
  description = "Wordpress auth key"
  sensitive   = true
}
variable "web_wordpress_secure_auth_key" {
  description = "Wordpress secure auth key"
  sensitive   = true
}
variable "web_wordpress_logged_in_key" {
  description = "Wordpress logged in key"
  sensitive   = true
}
variable "web_wordpress_nonce_key" {
  description = "Wordpress nonce key"
  sensitive   = true
}
variable "web_wordpress_auth_salt" {
  description = "Wordpress auth salt"
  sensitive   = true
}
variable "web_wordpress_secure_auth_salt" {
  description = "Wordpress secure auth salt"
  sensitive   = true
}
variable "web_wordpress_logged_in_salt" {
  description = "Wordpress logged in salt"
  sensitive   = true
}
variable "web_wordpress_nonce_salt" {
  description = "Wordpress nonce salt"
  sensitive   = true
}
variable "web_wordpress_akismet_api_key" {
  description = "Wordpress Akismet API key"
  sensitive   = true
}
variable "web_wordpress_s3_access_key_id" {
  description = "Wordpress S3 Access Key ID"
  sensitive   = true
}
variable "web_wordpress_s3_secret_access_key" {
  description = "Wordpress S3 Secret Access Key"
  sensitive   = true
}

# Uptime checks
variable "uptime_check_urls" {
  default     = []
  type        = list(string)
  description = "Uptime check HTTPS URLs"
}
variable "uptime_frequency" {
  description = "Uptime check frequency (ms)"
}
variable "uptime_timeout" {
  description = "Uptime check timeout (ms)"
}
