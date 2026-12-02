// Generated Code Do Not Modify
namespace bundle\input\automation\module;

class InputAutomationModuleService extends \java\lang\Object_ implements \bundle\input\automation\module\InputAutomationModuleServiceInterface {
    public dynamic $inputAutomationModuleInterfaceArray = null;
    public static bool $jci_InputAutomationModuleService = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationModuleService) {
            return;
        }
        self::$jci_InputAutomationModuleService = true;
    }

    public function initFields_InputAutomationModuleService(): this {
        return $this;
    }
    public function jinit_InputAutomationModuleService_1(dynamic $inputAutomationModuleInterfaceArray): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleService();
        $this->setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray);
        return $this;
    }
    public function getInputAutomationModuleInterfaceArray_0(): dynamic {
        return $this->inputAutomationModuleInterfaceArray;
    }
    public function setInputAutomationModuleInterfaceArray_1(dynamic $inputAutomationModuleInterfaceArray): void {
        $this->inputAutomationModuleInterfaceArray = $inputAutomationModuleInterfaceArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationModuleService(): void {
    \bundle\input\automation\module\InputAutomationModuleService::jclinit();
}

