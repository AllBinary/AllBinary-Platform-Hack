// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\ftp\configuration;

class FtpConfigurationData extends \java\lang\Object_ {
    public static bool $jci_FtpConfigurationData = false;
    public static dynamic $NAME = 'FTP_NAME';
    public static dynamic $SERVER = 'FTP_SERVER';
    public static dynamic $PATH = 'FTP_PATH';
    public static dynamic $USERNAME = 'FTP_USERNAME';
    public static dynamic $PASSWORD = 'FTP_PASSWORD';

    public static function jclinit(): void {
        if (self::$jci_FtpConfigurationData) {
            return;
        }
        self::$jci_FtpConfigurationData = true;
    }

    public function initFields_FtpConfigurationData(): this {
        return $this;
    }
    public function jinit_FtpConfigurationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FtpConfigurationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_FtpConfigurationData(): void {
    \org\allbinary\logic\communication\ftp\configuration\FtpConfigurationData::jclinit();
}

