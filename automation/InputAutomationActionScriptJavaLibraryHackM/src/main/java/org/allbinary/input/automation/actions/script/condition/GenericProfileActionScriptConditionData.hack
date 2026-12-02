// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition;

class GenericProfileActionScriptConditionData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileActionScriptConditionData = false;
    public static dynamic $NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileActionScriptConditionData) {
            return;
        }
        self::$jci_GenericProfileActionScriptConditionData = true;
    }

    public function initFields_GenericProfileActionScriptConditionData(): this {
        return $this;
    }
    public function jinit_GenericProfileActionScriptConditionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActionScriptConditionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileActionScriptConditionData(): void {
    \org\allbinary\input\automation\actions\script\condition\GenericProfileActionScriptConditionData::jclinit();
}

