// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile\actions;

class GenericProfileActionData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileActionData = false;
    public static dynamic $NAME = 'GENERIC_CONFIGURATION_PROFILE_ACTION_NAME';
    public static dynamic $SCRIPT = 'GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileActionData) {
            return;
        }
        self::$jci_GenericProfileActionData = true;
    }

    public function initFields_GenericProfileActionData(): this {
        return $this;
    }
    public function jinit_GenericProfileActionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileActionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileActionData(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\actions\GenericProfileActionData::jclinit();
}

