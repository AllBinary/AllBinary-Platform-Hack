// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile\actions;

class GenericProfileActionsData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileActionsData = false;
    public static dynamic $NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileActionsData) {
            return;
        }
        self::$jci_GenericProfileActionsData = true;
    }

    public function initFields_GenericProfileActionsData(): this {
        return $this;
    }
    public function jinit_GenericProfileActionsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActionsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileActionsData(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActionsData::jclinit();
}

