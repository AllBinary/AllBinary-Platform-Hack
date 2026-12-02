// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\ftp\configuration;

class FtpConfiguration extends \java\lang\Object_ implements \org\allbinary\logic\communication\ftp\configuration\FtpConfigurationInterface {
    public dynamic $ftpServer = null;
    public dynamic $ftpPath = null;
    public dynamic $ftpUserName = null;
    public dynamic $ftpPassword = null;
    public static bool $jci_FtpConfiguration = false;

    public static function jclinit(): void {
        if (self::$jci_FtpConfiguration) {
            return;
        }
        self::$jci_FtpConfiguration = true;
    }

    public function initFields_FtpConfiguration(): this {
        return $this;
    }
    public function jinit_FtpConfiguration_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FtpConfiguration();
        return $this;
    }
    public function jinit_FtpConfiguration_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_FtpConfiguration();
        $this->ftpServer = $hashMap->get_1(\org\allbinary\logic\communication\ftp\configuration\FtpConfigurationData::$SERVER);
        $this->ftpPath = $hashMap->get_1(\org\allbinary\logic\communication\ftp\configuration\FtpConfigurationData::$PATH);
        $this->ftpUserName = $hashMap->get_1(\org\allbinary\logic\communication\ftp\configuration\FtpConfigurationData::$USERNAME);
        $this->ftpPassword = $hashMap->get_1(\org\allbinary\logic\communication\ftp\configuration\FtpConfigurationData::$PASSWORD);
        return $this;
    }
    public function getServer_0(): dynamic {
        return $this->ftpServer;
    }
    public function getPath_0(): dynamic {
        return $this->ftpPath;
    }
    public function getUserName_0(): dynamic {
        return $this->ftpUserName;
    }
    public function getPassword_0(): dynamic {
        return $this->ftpPassword;
    }
    public function setServer_1(dynamic $value): void {
        $this->ftpServer = $value;
    }
    public function setPath_1(dynamic $value): void {
        $this->ftpPath = $value;
    }
    public function setUserName_1(dynamic $value): void {
        $this->ftpUserName = $value;
    }
    public function setPassword_1(dynamic $value): void {
        $this->ftpPassword = $value;
    }
}

<<__DynamicallyCallable>>
function jclinit_FtpConfiguration(): void {
    \org\allbinary\logic\communication\ftp\configuration\FtpConfiguration::jclinit();
}

