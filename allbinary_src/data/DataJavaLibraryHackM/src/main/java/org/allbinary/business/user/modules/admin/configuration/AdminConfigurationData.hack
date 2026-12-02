// Generated Code Do Not Modify
namespace org\allbinary\business\user\modules\admin\configuration;

class AdminConfigurationData extends \java\lang\Object_ {
    public static bool $jci_AdminConfigurationData = false;
    public static dynamic $CONTEXTNAME = 'Admin';

    public static function jclinit(): void {
        if (self::$jci_AdminConfigurationData) {
            return;
        }
        self::$jci_AdminConfigurationData = true;
    }

    public function initFields_AdminConfigurationData(): this {
        return $this;
    }

    public function jinit_AdminConfigurationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdminConfigurationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdminConfigurationData(): void {
    \org\allbinary\business\user\modules\admin\configuration\AdminConfigurationData::jclinit();
}

