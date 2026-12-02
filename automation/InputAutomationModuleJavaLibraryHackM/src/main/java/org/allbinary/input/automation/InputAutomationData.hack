// Generated Code Do Not Modify
namespace org\allbinary\input\automation;

class InputAutomationData extends \java\lang\Object_ {
    public static bool $jci_InputAutomationData = false;
    public static dynamic $NAME = 'INPUT_AUTOMATION';
    public static dynamic $INSTALLATION = 'INPUT_AUTOMATION_INSTALLATION';

    public static function jclinit(): void {
        if (self::$jci_InputAutomationData) {
            return;
        }
        self::$jci_InputAutomationData = true;
    }

    public function initFields_InputAutomationData(): this {
        return $this;
    }
    public function jinit_InputAutomationData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationData(): void {
    \org\allbinary\input\automation\InputAutomationData::jclinit();
}

