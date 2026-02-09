job "browser" {
  datacenters = ["homelab"]
  type        = "service"

  group "browser" {
    count = 1

    network {
      mode = "bridge"
      port "cdp" {
        to = 3000
      }
    }

    task "chrome" {
      driver = "docker"

      config {
        image = "browserless/chrome@sha256:57d19e414d9fe4ae9d2ab12ba768c97f38d51246c5b31af55a009205c136012f"
        ports = ["cdp"]
      }

      env {
        SCREEN_WIDTH            = "1920"
        SCREEN_HEIGHT           = "1080"
        SCREEN_DEPTH            = "16"
        ENABLE_DEBUGGER         = "false"
        PREBOOT_CHROME          = "true"
        CONNECTION_TIMEOUT      = "300000"
        MAX_CONCURRENT_SESSIONS = "10"
        DEFAULT_BLOCK_ADS       = "true"
        DEFAULT_STEALTH         = "true"
      }

      service {
        name = "browser-cdp"
        port = "cdp"
        tags = [
          "traefik.enable=true",
          "traefik.http.routers.browser-cdp.rule=Host(`browser.lab.sellingtron.com`)",
          "traefik.http.routers.browser-cdp.entrypoints=websecure",
          "traefik.http.routers.browser-cdp.tls.certresolver=letsencrypt"
        ]
        check {
          type     = "tcp"
          interval = "10s"
          timeout  = "2s"
        }
      }

      resources {
        cpu    = 1000
        memory = 2048
      }
    }
  }
}
