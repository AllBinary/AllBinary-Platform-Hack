// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition;

class TimeIntervalActionScriptConditionData extends \java\lang\Object_ {
    public static bool $jci_TimeIntervalActionScriptConditionData = false;
    public static dynamic $NAME = 'TIME_INTERVAL_ACTION_CONDITION_NAME';
    public static dynamic $TIME = 'TIME_INTERVAL_ACTION_CONDITION_TIME';

    public static function jclinit(): void {
        if (self::$jci_TimeIntervalActionScriptConditionData) {
            return;
        }
        self::$jci_TimeIntervalActionScriptConditionData = true;
    }

    public function initFields_TimeIntervalActionScriptConditionData(): this {
        return $this;
    }
    public function jinit_TimeIntervalActionScriptConditionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TimeIntervalActionScriptConditionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TimeIntervalActionScriptConditionData(): void {
    \org\allbinary\input\automation\actions\script\condition\TimeIntervalActionScriptConditionData::jclinit();
}

