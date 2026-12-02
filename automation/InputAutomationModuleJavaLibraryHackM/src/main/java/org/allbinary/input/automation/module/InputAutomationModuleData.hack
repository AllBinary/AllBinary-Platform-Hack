// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module;

class InputAutomationModuleData extends \java\lang\Object_ {
    public static bool $jci_InputAutomationModuleData = false;
    public static dynamic $NAME = 'INPUT_AUTOMATION_MODULE';
    public static dynamic $MODULE_NAME_END = ' Module';

    public static function jclinit(): void {
        if (self::$jci_InputAutomationModuleData) {
            return;
        }
        self::$jci_InputAutomationModuleData = true;
    }

    public function initFields_InputAutomationModuleData(): this {
        return $this;
    }
    public function jinit_InputAutomationModuleData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InputAutomationModuleData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InputAutomationModuleData(): void {
    \org\allbinary\input\automation\module\InputAutomationModuleData::jclinit();
}

