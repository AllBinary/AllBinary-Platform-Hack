// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile;

class GenericProfileData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileData = false;
    public static dynamic $NAME = 'GENERIC_PROFILE_NAME';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileData) {
            return;
        }
        self::$jci_GenericProfileData = true;
    }

    public function initFields_GenericProfileData(): this {
        return $this;
    }
    public function jinit_GenericProfileData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileData(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileData::jclinit();
}

