// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class AppNameLicensingAdConfiguration extends \org\allbinary\business\advertisement\AdConfiguration {
    public static bool $jci_AppNameLicensingAdConfiguration = false;

    public static function jclinit(): void {
        if (self::$jci_AppNameLicensingAdConfiguration) {
            return;
        }
        self::$jci_AppNameLicensingAdConfiguration = true;
    }

    public function initFields_AppNameLicensingAdConfiguration(): this {
        return $this;
    }
    public function jinit_AppNameLicensingAdConfiguration_0(): this {
        $this->jinit_AdConfiguration_1(\JR::arr(vec[\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING]));
        $this->initFields_AppNameLicensingAdConfiguration();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AppNameLicensingAdConfiguration(): void {
    \org\allbinary\business\advertisement\AppNameLicensingAdConfiguration::jclinit();
}

