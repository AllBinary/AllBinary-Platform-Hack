// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition\processors\input;

class KeyboardActionScriptInputData extends \java\lang\Object_ {
    public static bool $jci_KeyboardActionScriptInputData = false;
    public static dynamic $NAME = 'KEY_ACTION_INPUT_NAME';
    public static dynamic $KEY = 'KEY_ACTION_INPUT_KEY';
    public static dynamic $DELAY_BETWEEN_KEYS = 'KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS';
    public static dynamic $PRESS = 'KEY_ACTION_INPUT_PRESS';
    public static dynamic $RELEASE = 'KEY_ACTION_INPUT_RELEASE';

    public static function jclinit(): void {
        if (self::$jci_KeyboardActionScriptInputData) {
            return;
        }
        self::$jci_KeyboardActionScriptInputData = true;
    }

    public function initFields_KeyboardActionScriptInputData(): this {
        return $this;
    }
    public function jinit_KeyboardActionScriptInputData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_KeyboardActionScriptInputData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyboardActionScriptInputData(): void {
    \org\allbinary\input\automation\actions\script\condition\processors\input\KeyboardActionScriptInputData::jclinit();
}

