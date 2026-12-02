// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user\event;

class UserEmailEventConfigurationData extends \java\lang\Object_ {
    public static bool $jci_UserEmailEventConfigurationData = false;
    public static dynamic $NAME = 'EMAIL_EVENT_CONFIGURATION_NAME';
    public static dynamic $LISTENER_CLASSPATH = 'EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH';

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventConfigurationData) {
            return;
        }
        self::$jci_UserEmailEventConfigurationData = true;
    }

    public function initFields_UserEmailEventConfigurationData(): this {
        return $this;
    }
    public function jinit_UserEmailEventConfigurationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventConfigurationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventConfigurationData(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationData::jclinit();
}

