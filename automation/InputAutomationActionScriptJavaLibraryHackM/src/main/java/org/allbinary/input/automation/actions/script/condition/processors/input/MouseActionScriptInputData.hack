// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition\processors\input;

class MouseActionScriptInputData extends \java\lang\Object_ {
    public static bool $jci_MouseActionScriptInputData = false;
    public static dynamic $NAME = 'MOUSE_ACTION_INPUT_NAME';
    public static dynamic $BUTTONS = 'MOUSE_ACTION_INPUT_BUTTONS';
    public static dynamic $MOVE = 'MOUSE_ACTION_INPUT_MOVE';
    public static dynamic $MOVE_X = 'MOUSE_ACTION_INPUT_MOVE_X';
    public static dynamic $MOVE_Y = 'MOUSE_ACTION_INPUT_MOVE_Y';

    public static function jclinit(): void {
        if (self::$jci_MouseActionScriptInputData) {
            return;
        }
        self::$jci_MouseActionScriptInputData = true;
    }

    public function initFields_MouseActionScriptInputData(): this {
        return $this;
    }
    public function jinit_MouseActionScriptInputData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MouseActionScriptInputData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_MouseActionScriptInputData(): void {
    \org\allbinary\input\automation\actions\script\condition\processors\input\MouseActionScriptInputData::jclinit();
}

