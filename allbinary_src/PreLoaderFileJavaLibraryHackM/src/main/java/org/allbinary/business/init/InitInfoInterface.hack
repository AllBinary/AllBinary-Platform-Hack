// Generated Code Do Not Modify
namespace org\allbinary\business\init;

interface InitInfoInterface {
}

class InitInfoInterface_jstatics {
    public static bool $jci_InitInfoInterface = false;

    public static function jclinit(): void {
        if (self::$jci_InitInfoInterface) {
            return;
        }
        self::$jci_InitInfoInterface = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitInfoInterface(): void {
    \org\allbinary\business\init\InitInfoInterface_jstatics::jclinit();
}

