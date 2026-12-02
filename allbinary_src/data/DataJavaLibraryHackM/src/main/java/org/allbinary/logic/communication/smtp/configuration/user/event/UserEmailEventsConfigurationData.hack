// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user\event;

class UserEmailEventsConfigurationData extends \java\lang\Object_ {
    public static bool $jci_UserEmailEventsConfigurationData = false;
    public static dynamic $NAME = 'EMAIL_EVENTS_CONFIGURATION_NAME';

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventsConfigurationData) {
            return;
        }
        self::$jci_UserEmailEventsConfigurationData = true;
    }

    public function initFields_UserEmailEventsConfigurationData(): this {
        return $this;
    }
    public function jinit_UserEmailEventsConfigurationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventsConfigurationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventsConfigurationData(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventsConfigurationData::jclinit();
}

