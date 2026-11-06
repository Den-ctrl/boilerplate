# /jobs is mounted behind Devise (admins only) in config/routes.rb.
MissionControl::Jobs.http_basic_auth_enabled = false
