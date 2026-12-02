// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\osgi;

class InputAutomationModuleServiceFactory extends \java\lang\Object_ implements \org\osgi\framework\ServiceFactory {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $inputAutomationModuleInterfaceArray = null;
    public static bool $jci_InputAutomationModuleServiceFactory = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationModuleServiceFactory) {
            return;
        }
        self::$jci_InputAutomationModuleServiceFactory = true;
    }

    public function initFields_InputAutomationModuleServiceFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationModuleServiceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleServiceFactory();
        return $this;
    }
    public function getService_2(dynamic $bundle, dynamic $registration): dynamic {
        $this->logUtil->putF_3($this->commonStrings->START, $this, 'getService');
        return (new \bundle\input\automation\module\InputAutomationModuleService())->jinit_InputAutomationModuleService_1($this->getInputAutomationModuleInterfaceArray_0());
    }
    public function ungetService_3(dynamic $bundle, dynamic $registration, dynamic $service): void {
    }
    public function getInputAutomationModuleInterfaceArray_0(): dynamic {
        return $this->inputAutomationModuleInterfaceArray;
    }
    public function setInputAutomationModuleInterfaceArray_1(dynamic $inputAutomationModuleInterfaceArray): void {
        $this->inputAutomationModuleInterfaceArray = $inputAutomationModuleInterfaceArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationModuleServiceFactory(): void {
    \org\allbinary\input\automation\module\osgi\InputAutomationModuleServiceFactory::jclinit();
}

