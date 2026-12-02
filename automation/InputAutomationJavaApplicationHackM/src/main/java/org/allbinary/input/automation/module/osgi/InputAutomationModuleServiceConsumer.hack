// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\osgi;

class InputAutomationModuleServiceConsumer extends \org\allbinary\osgi\service\InputAutomationServiceConsumer {
    public static bool $jci_InputAutomationModuleServiceConsumer = false;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationModuleServiceConsumer) {
            return;
        }
        self::$jci_InputAutomationModuleServiceConsumer = true;
    }

    public function initFields_InputAutomationModuleServiceConsumer(): this {
        return $this;
    }
    public function jinit_InputAutomationModuleServiceConsumer_1(dynamic $bundleContext): this {
        $this->jinit_InputAutomationServiceConsumer_3(\JR::classOf('\bundle\input\automation\module\InputAutomationModuleServiceInterface')->getName_0(), $bundleContext, (new \org\allbinary\input\automation\module\osgi\InputAutomationModuleOSGIServiceVisitor())->jinit_InputAutomationModuleOSGIServiceVisitor_0());
        $this->initFields_InputAutomationModuleServiceConsumer();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationModuleServiceConsumer(): void {
    \org\allbinary\input\automation\module\osgi\InputAutomationModuleServiceConsumer::jclinit();
}

