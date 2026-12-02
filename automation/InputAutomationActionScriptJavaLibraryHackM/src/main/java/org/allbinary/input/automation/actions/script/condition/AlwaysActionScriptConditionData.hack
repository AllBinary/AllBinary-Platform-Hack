// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition;

class AlwaysActionScriptConditionData extends \java\lang\Object_ {
    public static bool $jci_AlwaysActionScriptConditionData = false;
    public static dynamic $NAME = 'ALWAYS_ACTION_CONDITION_NAME';
    public static dynamic $IS_ON = 'ALWAYS_ACTION_CONDITION_IS_ON';

    public static function jclinit(): void {
        if (self::$jci_AlwaysActionScriptConditionData) {
            return;
        }
        self::$jci_AlwaysActionScriptConditionData = true;
    }

    public function initFields_AlwaysActionScriptConditionData(): this {
        return $this;
    }
    public function jinit_AlwaysActionScriptConditionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AlwaysActionScriptConditionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AlwaysActionScriptConditionData(): void {
    \org\allbinary\input\automation\actions\script\condition\AlwaysActionScriptConditionData::jclinit();
}

