// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\server;

class EmailServerConfigurationData extends \java\lang\Object_ {
    public static bool $jci_EmailServerConfigurationData = false;
    public static dynamic $NAME = 'EMAIL_SERVER_CONFIGURATION_NAME';
    public static dynamic $SERVER = 'EMAIL_SERVER_CONFIGURATION_SERVER';
    public static dynamic $ACCOUNT = 'EMAIL_SERVER_CONFIGURATION_ACCOUNT';
    public static dynamic $PASSWORD = 'EMAIL_SERVER_CONFIGURATION_PASSWORD';

    public static function jclinit(): void {
        if (self::$jci_EmailServerConfigurationData) {
            return;
        }
        self::$jci_EmailServerConfigurationData = true;
    }

    public function initFields_EmailServerConfigurationData(): this {
        return $this;
    }
    public function jinit_EmailServerConfigurationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EmailServerConfigurationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EmailServerConfigurationData(): void {
    \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::jclinit();
}

