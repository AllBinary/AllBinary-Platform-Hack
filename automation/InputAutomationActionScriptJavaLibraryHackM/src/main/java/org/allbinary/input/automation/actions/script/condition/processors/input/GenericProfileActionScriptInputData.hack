// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition\processors\input;

class GenericProfileActionScriptInputData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileActionScriptInputData = false;
    public static dynamic $NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME';
    public static dynamic $TYPE = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE';
    public static dynamic $DELAY = 'GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileActionScriptInputData) {
            return;
        }
        self::$jci_GenericProfileActionScriptInputData = true;
    }

    public function initFields_GenericProfileActionScriptInputData(): this {
        return $this;
    }
    public function jinit_GenericProfileActionScriptInputData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActionScriptInputData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileActionScriptInputData(): void {
    \org\allbinary\input\automation\actions\script\condition\processors\input\GenericProfileActionScriptInputData::jclinit();
}

