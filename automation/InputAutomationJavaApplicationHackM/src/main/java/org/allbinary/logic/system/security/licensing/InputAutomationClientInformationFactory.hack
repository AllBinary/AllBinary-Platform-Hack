// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\licensing;

class InputAutomationClientInformationFactory extends \java\lang\Object_ {
    public static bool $jci_InputAutomationClientInformationFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_InputAutomationClientInformationFactory) {
            return;
        }
        self::$jci_InputAutomationClientInformationFactory = true;
        self::$instance = (new \org\allbinary\logic\system\security\licensing\InputAutomationClientInformation())->jinit_InputAutomationClientInformation_0();
    }

    public function initFields_InputAutomationClientInformationFactory(): this {
        return $this;
    }

    public function jinit_InputAutomationClientInformationFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationClientInformationFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationClientInformationFactory(): void {
    \org\allbinary\logic\system\security\licensing\InputAutomationClientInformationFactory::jclinit();
}

