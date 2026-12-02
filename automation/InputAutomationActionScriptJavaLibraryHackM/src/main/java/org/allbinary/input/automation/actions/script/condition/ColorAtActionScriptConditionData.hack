// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition;

class ColorAtActionScriptConditionData extends \java\lang\Object_ {
    public static bool $jci_ColorAtActionScriptConditionData = false;
    public static dynamic $NAME = 'COLOR_AT_ACTION_CONDITION_NAME';
    public static dynamic $LOCATION_X = 'COLOR_AT_ACTION_CONDITION_LOCATION_X';
    public static dynamic $LOCATION_Y = 'COLOR_AT_ACTION_CONDITION_LOCATION_Y';
    public static dynamic $MIN_RED = 'COLOR_AT_ACTION_CONDITION_MIN_RED';
    public static dynamic $MAX_RED = 'COLOR_AT_ACTION_CONDITION_MAX_RED';
    public static dynamic $MIN_GREEN = 'COLOR_AT_ACTION_CONDITION_MIN_GREEN';
    public static dynamic $MAX_GREEN = 'COLOR_AT_ACTION_CONDITION_MAX_GREEN';
    public static dynamic $MIN_BLUE = 'COLOR_AT_ACTION_CONDITION_MIN_BLUE';
    public static dynamic $MAX_BLUE = 'COLOR_AT_ACTION_CONDITION_MAX_BLUE';

    public static function jclinit(): void {
        if (self::$jci_ColorAtActionScriptConditionData) {
            return;
        }
        self::$jci_ColorAtActionScriptConditionData = true;
    }

    public function initFields_ColorAtActionScriptConditionData(): this {
        return $this;
    }
    public function jinit_ColorAtActionScriptConditionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ColorAtActionScriptConditionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorAtActionScriptConditionData(): void {
    \org\allbinary\input\automation\actions\script\condition\ColorAtActionScriptConditionData::jclinit();
}

