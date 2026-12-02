// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic;

class InputAutomationGenericModuleServiceFactory extends \org\allbinary\input\automation\module\osgi\InputAutomationModuleServiceFactory {
    public dynamic $logUtil = null;
    public static bool $jci_InputAutomationGenericModuleServiceFactory = false;
    public static dynamic $inputAutomationGenericModuleServiceFactory = null;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationGenericModuleServiceFactory) {
            return;
        }
        self::$jci_InputAutomationGenericModuleServiceFactory = true;
        self::$inputAutomationGenericModuleServiceFactory = (new \org\allbinary\input\automation\module\generic\InputAutomationGenericModuleServiceFactory())->jinit_InputAutomationGenericModuleServiceFactory_0();
    }

    public function initFields_InputAutomationGenericModuleServiceFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationGenericModuleServiceFactory_0(): this {
        $this->jinit_InputAutomationModuleServiceFactory_0();
        $this->initFields_InputAutomationGenericModuleServiceFactory();
        try {
            $inputAutomationModuleInterfaceArray = \JR::newArray(1, null);
            $inputAutomationModuleInterfaceArray->a[0] = (new \org\allbinary\input\automation\module\generic\GenericModuleFactory())->jinit_GenericModuleFactory_0();
            $this->setInputAutomationModuleInterfaceArray_1($inputAutomationModuleInterfaceArray);
        } catch (\Throwable $jxN67651) {
            $jcN67651 = \JR::caught($jxN67651);
            if (($jcN67651 is \java\lang\Exception)) {
                $e = $jcN67651;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN67651;
            }
        }
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$inputAutomationGenericModuleServiceFactory;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationGenericModuleServiceFactory(): void {
    \org\allbinary\input\automation\module\generic\InputAutomationGenericModuleServiceFactory::jclinit();
}

