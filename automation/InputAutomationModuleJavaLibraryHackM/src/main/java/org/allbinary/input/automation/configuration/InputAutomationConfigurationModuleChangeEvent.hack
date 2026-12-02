// Generated Code Do Not Modify
namespace org\allbinary\input\automation\configuration;

class InputAutomationConfigurationModuleChangeEvent extends \java\lang\Object_ {
    public dynamic $inputAutomationModuleConfiguration = null;
    public static bool $jci_InputAutomationConfigurationModuleChangeEvent = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationConfigurationModuleChangeEvent) {
            return;
        }
        self::$jci_InputAutomationConfigurationModuleChangeEvent = true;
    }

    public function initFields_InputAutomationConfigurationModuleChangeEvent(): this {
        return $this;
    }
    public function jinit_InputAutomationConfigurationModuleChangeEvent_1(dynamic $inputAutomationModuleConfiguration): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationConfigurationModuleChangeEvent();
        $this->setInputAutomationModuleConfiguration_1($inputAutomationModuleConfiguration);
        return $this;
    }
    public function getInputAutomationModuleConfiguration_0(): dynamic {
        return $this->inputAutomationModuleConfiguration;
    }
    public function setInputAutomationModuleConfiguration_1(dynamic $inputAutomationModuleConfiguration): void {
        $this->inputAutomationModuleConfiguration = $inputAutomationModuleConfiguration;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationConfigurationModuleChangeEvent(): void {
    \org\allbinary\input\automation\configuration\InputAutomationConfigurationModuleChangeEvent::jclinit();
}

