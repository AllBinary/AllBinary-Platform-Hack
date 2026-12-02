// Generated Code Do Not Modify
namespace org\osgi\framework;

interface Bundle {
}

class Bundle_jstatics {
    public static bool $jci_Bundle = false;

    public static function jclinit(): void {
        if (self::$jci_Bundle) {
            return;
        }
        self::$jci_Bundle = true;
    }
}

<<__DynamicallyCallable>>
function jclinit_Bundle(): void {
    \org\osgi\framework\Bundle_jstatics::jclinit();
}

