// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic;

class GenericInputAutomationAction extends \java\lang\Object_ implements \org\allbinary\input\automation\module\InputAutomationActionInterface {
    public static bool $jci_GenericInputAutomationAction = false;

    public static function jclinit(): void {
        if (self::$jci_GenericInputAutomationAction) {
            return;
        }
        self::$jci_GenericInputAutomationAction = true;
    }

    public function initFields_GenericInputAutomationAction(): this {
        return $this;
    }
    public function jinit_GenericInputAutomationAction_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericInputAutomationAction();
        return $this;
    }
    public function test_0(): void {
    }
    public function getInputRobotInterfaceArray_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericInputAutomationAction(): void {
    \org\allbinary\input\automation\module\generic\GenericInputAutomationAction::jclinit();
}

