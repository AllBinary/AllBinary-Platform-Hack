// Generated Code Do Not Modify
namespace org\allbinary\input\automation\osgi;

class InputAutomationServiceFactory extends \java\lang\Object_ implements \org\osgi\framework\ServiceFactory {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_InputAutomationServiceFactory = false;
    public static dynamic $inputAutomationServiceFactory = null;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationServiceFactory) {
            return;
        }
        self::$jci_InputAutomationServiceFactory = true;
        self::$inputAutomationServiceFactory = (new \org\allbinary\input\automation\osgi\InputAutomationServiceFactory())->jinit_InputAutomationServiceFactory_0();
    }

    public function initFields_InputAutomationServiceFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_InputAutomationServiceFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationServiceFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$inputAutomationServiceFactory;
    }
    public function getService_2(dynamic $bundle, dynamic $registration): dynamic {
        $this->logUtil->putF_3($this->commonStrings->START, $this, 'getService');
        return \org\allbinary\input\automation\InputAutomationJFrame::getInstance_0();
    }
    public function ungetService_3(dynamic $bundle, dynamic $registration, dynamic $service): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationServiceFactory(): void {
    \org\allbinary\input\automation\osgi\InputAutomationServiceFactory::jclinit();
}

