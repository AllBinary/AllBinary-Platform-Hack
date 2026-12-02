// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user;

class UserEmailConfigurationData extends \java\lang\Object_ {
    public static bool $jci_UserEmailConfigurationData = false;
    public static dynamic $NAME = 'USER_EMAIL_CONFIGURATION_NAME';

    public static function jclinit(): void {
        if (self::$jci_UserEmailConfigurationData) {
            return;
        }
        self::$jci_UserEmailConfigurationData = true;
    }

    public function initFields_UserEmailConfigurationData(): this {
        return $this;
    }
    public function jinit_UserEmailConfigurationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailConfigurationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailConfigurationData(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\UserEmailConfigurationData::jclinit();
}

