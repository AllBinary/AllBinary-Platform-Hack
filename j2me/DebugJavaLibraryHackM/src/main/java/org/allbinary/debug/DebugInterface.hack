// Generated Code Do Not Modify
namespace org\allbinary\debug;

interface DebugInterface {
}

class DebugInterface_jstatics {
    public static bool $jci_DebugInterface = false;

    public static function jclinit(): void {
        if (self::$jci_DebugInterface) {
            return;
        }
        self::$jci_DebugInterface = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_DebugInterface(): void {
    \org\allbinary\debug\DebugInterface_jstatics::jclinit();
}

