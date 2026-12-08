{ config, ...}:


{
  sops.secrets.uptime_kuma_db_password = {}; 
  services.uptime-kuma = { 
	enable = true; 
	settings = {
		PORT = "4000"; 
		UPTIME_KUMA_DB_HOSTNAME = "localhost";
		UPTIME_KUMA_DB_NAME = "uptime-kuma";
		UPTIME_KUMA_DB_PASSWORD = config.sops.placeholder.uptime_kuma_db_password;
		UPTIME_KUMA_DB_TYPE = "mariadb";
		UPTIME_KUMA_DB_USERNAME = "uptime-kuma";
	};
  }; 
}
