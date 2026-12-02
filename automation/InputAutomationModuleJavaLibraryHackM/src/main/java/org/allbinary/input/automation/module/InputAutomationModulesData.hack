// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module;

class InputAutomationModulesData extends \java\lang\Object_ {
    public static bool $jci_InputAutomationModulesData = false;
    public static dynamic $NAME = 'INPUT_AUTOMATION_MODULES';

    public static function jclinit(): void {
        if (self::$jci_InputAutomationModulesData) {
            return;
        }
        self::$jci_InputAutomationModulesData = true;
    }

    public function initFields_InputAutomationModulesData(): this {
        return $this;
    }
    public function jinit_InputAutomationModulesData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModulesData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationModulesData(): void {
    \org\allbinary\input\automation\module\InputAutomationModulesData::jclinit();
}

