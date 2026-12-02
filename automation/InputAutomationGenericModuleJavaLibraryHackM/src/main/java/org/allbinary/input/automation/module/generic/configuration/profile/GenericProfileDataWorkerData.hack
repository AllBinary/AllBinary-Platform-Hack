// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module\generic\configuration\profile;

class GenericProfileDataWorkerData extends \java\lang\Object_ {
    public static bool $jci_GenericProfileDataWorkerData = false;
    public static dynamic $NAME = 'GENERIC_PROFILE_DATA_WORKER_NAME';

    public static function jclinit(): void {
        if (self::$jci_GenericProfileDataWorkerData) {
            return;
        }
        self::$jci_GenericProfileDataWorkerData = true;
    }

    public function initFields_GenericProfileDataWorkerData(): this {
        return $this;
    }
    public function jinit_GenericProfileDataWorkerData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GenericProfileDataWorkerData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericProfileDataWorkerData(): void {
    \org\allbinary\input\automation\module\generic\configuration\profile\GenericProfileDataWorkerData::jclinit();
}

