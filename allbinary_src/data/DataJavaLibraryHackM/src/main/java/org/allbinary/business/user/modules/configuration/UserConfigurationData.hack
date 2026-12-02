// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\configuration;

class UserConfigurationData extends \java\lang\Object_ {
    public static bool $jci_UserConfigurationData = false;
    public static dynamic $NAME = 'USER_CONFIGURATION_NAME';
    public static dynamic $UNCRYPTED_EXTENSION = null;
    public static dynamic $ENCRYPTED_EXTENSION = null;

    public static function jclinit(): void {
        if (self::$jci_UserConfigurationData) {
            return;
        }
        self::$jci_UserConfigurationData = true;
        self::$UNCRYPTED_EXTENSION = \org\allbinary\logic\io\file\CommonDataFileStrings::getInstance_0()->UNCRYPTED_EXTENSION;
        self::$ENCRYPTED_EXTENSION = \org\allbinary\logic\io\file\CommonDataFileStrings::getInstance_0()->ENCRYPTED_EXTENSION;
    }

    public function initFields_UserConfigurationData(): this {
        return $this;
    }
    public function jinit_UserConfigurationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserConfigurationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserConfigurationData(): void {
    \org\allbinary\business\user\modules\configuration\UserConfigurationData::jclinit();
}

