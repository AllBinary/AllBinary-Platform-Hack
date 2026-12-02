// Generated Code Do Not Modify
namespace org\allbinary\init;

interface InitInterface {
}

class InitInterface_jstatics {
    public static bool $jci_InitInterface = false;

    public static function jclinit(): void {
        if (self::$jci_InitInterface) {
            return;
        }
        self::$jci_InitInterface = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitInterface(): void {
    \org\allbinary\init\InitInterface_jstatics::jclinit();
}

