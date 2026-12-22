# Network policy for pods in same namespace
resource "kubernetes_network_policy_v1" "web_network_policy_same_ns" {
  metadata {
    name      = "allow-same-namespace"
    namespace = var.web_namespace
  }
  spec {
    policy_types = ["Ingress"]
    pod_selector {
    }
    ingress {
      from {
        pod_selector {
        }
      }
    }
  }
}

# Network policy for agentgateway
resource "kubernetes_network_policy_v1" "web_network_policy_agentgateway" {
  metadata {
    name      = "allow-agentgateway"
    namespace = var.web_namespace
  }
  spec {
    policy_types = ["Ingress"]
    pod_selector {
    }
    ingress {
      from {
        namespace_selector {
          match_labels = {
            "name" = "agentgateway-system"
          }
        }
      }
    }
  }
}

# Network policy for ingress
resource "kubernetes_network_policy_v1" "web_network_policy_ingress_nginx" {
  metadata {
    name      = "allow-ingress-nginx"
    namespace = var.web_namespace
  }
  spec {
    policy_types = ["Ingress"]
    pod_selector {
    }
    ingress {
      from {
        namespace_selector {
          match_labels = {
            "name" = "ingress-nginx"
          }
        }
      }
    }
  }
}

# Backups
resource "helm_release" "web_backups" {
  name      = "backups"
  chart     = "${path.module}/web/charts/backups"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/backups.values.yaml")]

  set_sensitive = [
    {
      name  = "secrets.gcs.sa"
      value = base64encode(var.web_backups_sa)
    },
    {
      name  = "secrets.s3.accessKeyId"
      value = var.web_backups_s3_access_key_id
    },
    {
      name  = "secrets.s3.secretAccessKey"
      value = var.web_backups_s3_secret_access_key
    },
    {
      name  = "secrets.swift.openrc"
      value = var.web_backups_openrc
    },
    {
      name  = "secrets.mysql.username"
      value = var.web_backups_mysql_username
    },
    {
      name  = "secrets.mysql.password"
      value = var.web_backups_mysql_password
    }
  ]
}

# Default backend
resource "helm_release" "web_default_backend" {
  name      = "default-backend"
  chart     = "${path.module}/web/charts/default-backend"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/default-backend.values.yaml")]
}

# Apache web server
resource "helm_release" "web_apache" {
  name      = "apache"
  chart     = "${path.module}/web/charts/apache"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/apache.values.yaml")]
}

# Collabora Online
resource "helm_release" "web_collabora" {
  count      = var.web_collabora_enabled ? 1 : 0
  name       = "collabora"
  repository = "https://collaboraonline.github.io/online/"
  chart      = "collabora-online"
  version    = var.web_collabora_version
  namespace  = var.web_namespace

  values = [file("${path.module}/web/values/collabora.values.yaml")]

  set_sensitive = [
    {
      name  = "collabora.username"
      value = var.web_collabora_username
    },
    {
      name  = "collabora.password"
      value = var.web_collabora_password
    }
  ]
}

# Euro-Office
resource "helm_release" "web_euro_office" {
  count     = var.web_euro_office_enabled ? 1 : 0
  name      = "euro-office"
  chart     = "${path.module}/web/charts/euro-office"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/euro-office.values.yaml")]

  set_sensitive = [
    {
      name  = "env.JWT_SECRET"
      value = var.web_euro_office_jwt_secret
    }
  ]
}

# Home server
resource "helm_release" "web_homeserver" {
  name      = "homeserver"
  chart     = "${path.module}/web/charts/homeserver"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/homeserver.values.yaml")]
}

# KaraPlan
resource "helm_release" "web_karaplan" {
  name      = "karaplan"
  chart     = "${path.module}/web/charts/karaplan"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/karaplan.values.yaml")]

  set_sensitive = [
    {
      name  = "env.SPRING_DATASOURCE_USERNAME"
      value = var.web_karaplan_db_username
    },
    {
      name  = "env.SPRING_DATASOURCE_PASSWORD"
      value = var.web_karaplan_db_password
    },
    {
      name  = "env.SPRING_SECURITY_OAUTH2_CLIENT_REGISTRATION_GOOGLE_CLIENTID"
      value = var.web_karaplan_google_oauth_clientid
    },
    {
      name  = "env.SPRING_SECURITY_OAUTH2_CLIENT_REGISTRATION_GOOGLE_CLIENTSECRET"
      value = var.web_karaplan_google_oauth_clientsecret
    },
    {
      name  = "env.SPRING_SECURITY_OAUTH2_CLIENT_REGISTRATION_GITHUB_CLIENTID"
      value = var.web_karaplan_github_oauth_clientid
    },
    {
      name  = "env.SPRING_SECURITY_OAUTH2_CLIENT_REGISTRATION_GITHUB_CLIENTSECRET"
      value = var.web_karaplan_github_oauth_clientsecret
    }
  ]
}

# LDAP directory
resource "helm_release" "web_ldap" {
  name      = "ldap"
  chart     = "${path.module}/web/charts/ldap"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/ldap.values.yaml")]

  set_sensitive = [
    {
      name  = "secrets.root.password"
      value = var.web_ldap_root_password
    }
  ]
}

# Mail server (outbound only)
resource "helm_release" "web_mailserver" {
  name      = "mailserver"
  chart     = "${path.module}/web/charts/mailserver"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/mailserver.values.yaml")]

  set_sensitive = [
    {
      name  = "dkim.config.privateKey"
      value = var.web_mailserver_dkim_private_key
    }
  ]
}

# Matomo
resource "helm_release" "web_matomo" {
  name      = "matomo"
  chart     = "${path.module}/web/charts/matomo"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/matomo.values.yaml")]

  set_sensitive = [
    {
      name  = "config.matomo.database.username"
      value = var.web_matomo_db_username
    },
    {
      name  = "config.matomo.database.password"
      value = var.web_matomo_db_password
    },
    {
      name  = "config.matomo.General.salt"
      value = var.web_matomo_salt
    }
  ]
}

# MySQL database
resource "helm_release" "web_mysql" {
  name      = "mysql"
  chart     = "${path.module}/web/charts/mysql"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/mysql.values.yaml")]

  set_sensitive = [
    {
      name  = "env.MYSQL_ROOT_PASSWORD"
      value = var.web_mysql_root_password
    }
  ]
}
resource "helm_release" "web_mysql_slave" {
  name      = "mysql-slave"
  chart     = "${path.module}/web/charts/mysql"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/mysql-slave.values.yaml")]
}

# Nextcloud
resource "helm_release" "web_nextcloud" {
  name      = "nextcloud"
  chart     = "${path.module}/web/charts/nextcloud"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/nextcloud.values.yaml")]

  set_sensitive = [
    {
      name  = "env.MYSQL_USER"
      value = var.web_nextcloud_db_username
    },
    {
      name  = "env.MYSQL_PASSWORD"
      value = var.web_nextcloud_db_password
    },
    {
      name  = "env.OBJECTSTORE_S3_KEY"
      value = var.web_nextcloud_s3_access_key_id
    },
    {
      name  = "env.OBJECTSTORE_S3_SECRET"
      value = var.web_nextcloud_s3_secret_access_key
    }
  ]
}

# Redis cache server
resource "helm_release" "web_redis" {
  name      = "redis"
  chart     = "${path.module}/web/charts/redis"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/redis.values.yaml")]
}

# Wordpress
resource "helm_release" "web_wordpress" {
  name      = "wordpress"
  chart     = "${path.module}/web/charts/wordpress"
  namespace = var.web_namespace

  values = [file("${path.module}/web/values/wordpress.values.yaml")]

  set_sensitive = [
    {
      name  = "env.WORDPRESS_DB_USER"
      value = var.web_wordpress_db_username
    },
    {
      name  = "env.WORDPRESS_DB_PASSWORD"
      value = var.web_wordpress_db_password
    },
    {
      name  = "env.WORDPRESS_AUTH_KEY"
      value = var.web_wordpress_auth_key
    },
    {
      name  = "env.WORDPRESS_SECURE_AUTH_KEY"
      value = var.web_wordpress_secure_auth_key
    },
    {
      name  = "env.WORDPRESS_LOGGED_IN_KEY"
      value = var.web_wordpress_logged_in_key
    },
    {
      name  = "env.WORDPRESS_NONCE_KEY"
      value = var.web_wordpress_nonce_key
    },
    {
      name  = "env.WORDPRESS_AUTH_SALT"
      value = var.web_wordpress_auth_salt
    },
    {
      name  = "env.WORDPRESS_SECURE_AUTH_SALT"
      value = var.web_wordpress_secure_auth_salt
    },
    {
      name  = "env.WORDPRESS_LOGGED_IN_SALT"
      value = var.web_wordpress_logged_in_salt
    },
    {
      name  = "env.WORDPRESS_NONCE_SALT"
      value = var.web_wordpress_nonce_salt
    },
    {
      name  = "env.WPCOM_API_KEY"
      value = var.web_wordpress_akismet_api_key
    },
    {
      name  = "env.ADVMO_MINIO_KEY"
      value = var.web_wordpress_s3_access_key_id
    },
    {
      name  = "env.ADVMO_MINIO_SECRET"
      value = var.web_wordpress_s3_secret_access_key
    }
  ]
}
