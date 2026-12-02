// Generated Code Do Not Modify
namespace org\allbinary\input\automation\actions\script\condition\processors;

class GenericProfileActionScriptProcessorData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileActionScriptProcessorData = false;
    public static dynamic $NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileActionScriptProcessorData) {
            return;
        }
        self::$jci_GenericProfileActionScriptProcessorData = true;
    }

    public function initFields_GenericProfileActionScriptProcessorData(): this {
        return $this;
    }
    public function jinit_GenericProfileActionScriptProcessorData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActionScriptProcessorData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileActionScriptProcessorData(): void {
    \org\allbinary\input\automation\actions\script\condition\processors\GenericProfileActionScriptProcessorData::jclinit();
}

