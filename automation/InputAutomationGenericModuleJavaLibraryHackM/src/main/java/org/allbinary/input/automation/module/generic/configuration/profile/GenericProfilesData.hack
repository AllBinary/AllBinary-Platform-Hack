// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile;

class GenericProfilesData extends \java\lang\Object_ {
    public static bool $jci_GenericProfilesData = false;
    public static dynamic $NAME = 'GENERIC_PROFILES_NAME';

    public static function jclinit(): void {
        if (self::$jci_GenericProfilesData) {
            return;
        }
        self::$jci_GenericProfilesData = true;
    }

    public function initFields_GenericProfilesData(): this {
        return $this;
    }
    public function jinit_GenericProfilesData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfilesData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfilesData(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfilesData::jclinit();
}

