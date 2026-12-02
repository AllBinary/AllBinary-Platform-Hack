// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\actions\script\condition\processors\output;

class GenericProfileActionScriptOutputData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileActionScriptOutputData = false;
    public static dynamic $NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME';
    public static dynamic $TYPE = 'GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileActionScriptOutputData) {
            return;
        }
        self::$jci_GenericProfileActionScriptOutputData = true;
    }

    public function initFields_GenericProfileActionScriptOutputData(): this {
        return $this;
    }
    public function jinit_GenericProfileActionScriptOutputData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActionScriptOutputData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileActionScriptOutputData(): void {
    \org\allbinary\input\automation\module\actions\script\condition\processors\output\GenericProfileActionScriptOutputData::jclinit();
}

