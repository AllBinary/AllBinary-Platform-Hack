// Generated Code Do Not Modify
namespace org\allbinary\input\automation\configuration;

class InputAutomationConfigurationUtil extends \java\lang\Object_ {
    public static bool $jci_InputAutomationConfigurationUtil = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationConfigurationUtil) {
            return;
        }
        self::$jci_InputAutomationConfigurationUtil = true;
    }

    public function initFields_InputAutomationConfigurationUtil(): this {
        return $this;
    }
    public function jinit_InputAutomationConfigurationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationConfigurationUtil();
        return $this;
    }
    public static function getChangeEvent_1(dynamic $inputAutomationModuleInterface): dynamic {
        $inputAutomationModuleConfiguration = (new \org\allbinary\input\automation\module\configuration\InputAutomationModuleConfiguration())->jinit_InputAutomationModuleConfiguration_1($inputAutomationModuleInterface);
        $inputAutomationConfigurationModuleChangeEvent = (new \org\allbinary\input\automation\configuration\InputAutomationConfigurationModuleChangeEvent())->jinit_InputAutomationConfigurationModuleChangeEvent_1($inputAutomationModuleConfiguration);
        return $inputAutomationConfigurationModuleChangeEvent;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationConfigurationUtil(): void {
    \org\allbinary\input\automation\configuration\InputAutomationConfigurationUtil::jclinit();
}

