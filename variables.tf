variable "bedrockagentcore_oauth2_credential_providers" {
  description = <<EOT
Map of bedrockagentcore_oauth2_credential_providers, attributes below
Required:
    - credential_provider_vendor
    - name
Optional:
    - region
    - tags
    - oauth2_provider_config (block):
        - atlassian_oauth2_provider_config (optional, block):
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
        - custom_oauth2_provider_config (optional, block):
            - client_authentication_method (optional)
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
            - oauth_discovery (optional, block):
                - authorization_server_metadata (optional, block):
                    - authorization_endpoint (required)
                    - issuer (required)
                    - response_types (optional)
                    - token_endpoint (required)
                    - token_endpoint_auth_methods (optional)
                - discovery_url (optional)
            - on_behalf_of_token_exchange_config (optional, block):
                - grant_type (required)
                - token_exchange_grant_type_config (optional, block):
                    - actor_token_content (required)
                    - actor_token_scopes (optional)
            - private_endpoint (optional, block):
                - managed_vpc_resource (optional, block):
                    - endpoint_ip_address_type (required)
                    - routing_domain (optional)
                    - security_group_ids (optional)
                    - subnet_ids (required)
                    - tags (optional)
                    - vpc_identifier (required)
                - self_managed_lattice_resource (optional, block):
                    - resource_configuration_identifier (optional)
            - private_endpoint_override (optional, block):
                - domain (required)
                - private_endpoint (optional, block):
                    - managed_vpc_resource (optional, block):
                        - endpoint_ip_address_type (required)
                        - routing_domain (optional)
                        - security_group_ids (optional)
                        - subnet_ids (required)
                        - tags (optional)
                        - vpc_identifier (required)
                    - self_managed_lattice_resource (optional, block):
                        - resource_configuration_identifier (optional)
            - private_key_jwt_config (optional, block):
                - additional_header_claims (optional)
                - additional_payload_claims (optional)
                - private_key_source (optional, block):
                    - kms_key_source (optional, block):
                        - kms_key_arn (required)
                - signing_algorithm (optional)
        - github_oauth2_provider_config (optional, block):
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
        - google_oauth2_provider_config (optional, block):
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
        - included_oauth2_provider_config (optional, block):
            - authorization_endpoint (optional)
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
            - issuer (optional)
            - token_endpoint (optional)
        - linkedin_oauth2_provider_config (optional, block):
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
        - microsoft_oauth2_provider_config (optional, block):
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
            - tenant_id (optional)
            - tenant_id_wo (optional)
            - tenant_id_wo_version (optional)
        - salesforce_oauth2_provider_config (optional, block):
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
        - slack_oauth2_provider_config (optional, block):
            - client_credentials_wo_version (optional)
            - client_id (optional)
            - client_id_wo (optional)
            - client_secret (optional)
            - client_secret_config (optional, block):
                - json_key (required)
                - secret_id (required)
            - client_secret_source (optional)
            - client_secret_wo (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    credential_provider_vendor = string
    name                       = string
    region                     = optional(string)
    tags                       = optional(map(string))
    oauth2_provider_config = optional(list(object({
      atlassian_oauth2_provider_config = optional(list(object({
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
      })))
      custom_oauth2_provider_config = optional(list(object({
        client_authentication_method  = optional(string)
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
        oauth_discovery = optional(list(object({
          authorization_server_metadata = optional(list(object({
            authorization_endpoint      = string
            issuer                      = string
            response_types              = optional(set(string))
            token_endpoint              = string
            token_endpoint_auth_methods = optional(list(string))
          })))
          discovery_url = optional(string)
        })))
        on_behalf_of_token_exchange_config = optional(list(object({
          grant_type = string
          token_exchange_grant_type_config = optional(list(object({
            actor_token_content = string
            actor_token_scopes  = optional(set(string))
          })))
        })))
        private_endpoint = optional(list(object({
          managed_vpc_resource = optional(list(object({
            endpoint_ip_address_type = string
            routing_domain           = optional(string)
            security_group_ids       = optional(set(string))
            subnet_ids               = set(string)
            tags                     = optional(map(string))
            vpc_identifier           = string
          })))
          self_managed_lattice_resource = optional(list(object({
            resource_configuration_identifier = optional(string)
          })))
        })))
        private_endpoint_override = optional(list(object({
          domain = string
          private_endpoint = optional(list(object({
            managed_vpc_resource = optional(list(object({
              endpoint_ip_address_type = string
              routing_domain           = optional(string)
              security_group_ids       = optional(set(string))
              subnet_ids               = set(string)
              tags                     = optional(map(string))
              vpc_identifier           = string
            })))
            self_managed_lattice_resource = optional(list(object({
              resource_configuration_identifier = optional(string)
            })))
          })))
        })))
        private_key_jwt_config = optional(list(object({
          additional_header_claims  = optional(map(string))
          additional_payload_claims = optional(map(string))
          private_key_source = optional(list(object({
            kms_key_source = optional(list(object({
              kms_key_arn = string
            })))
          })))
          signing_algorithm = optional(string)
        })))
      })))
      github_oauth2_provider_config = optional(list(object({
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
      })))
      google_oauth2_provider_config = optional(list(object({
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
      })))
      included_oauth2_provider_config = optional(list(object({
        authorization_endpoint        = optional(string)
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
        issuer               = optional(string)
        token_endpoint       = optional(string)
      })))
      linkedin_oauth2_provider_config = optional(list(object({
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
      })))
      microsoft_oauth2_provider_config = optional(list(object({
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
        tenant_id            = optional(string)
        tenant_id_wo         = optional(string)
        tenant_id_wo_version = optional(number)
      })))
      salesforce_oauth2_provider_config = optional(list(object({
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
      })))
      slack_oauth2_provider_config = optional(list(object({
        client_credentials_wo_version = optional(number)
        client_id                     = optional(string)
        client_id_wo                  = optional(string)
        client_secret                 = optional(string)
        client_secret_config = optional(list(object({
          json_key  = string
          secret_id = string
        })))
        client_secret_source = optional(string)
        client_secret_wo     = optional(string)
      })))
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

