// Generated Code Do Not Modify
namespace org\osgi\framework;

interface Constants {
}

class Constants_jstatics {
    public static bool $jci_Constants = false;
    public static dynamic $BUNDLE_SYMBOLICNAME = null;

    public static function jclinit(): void {
        if (self::$jci_Constants) {
            return;
        }
        self::$jci_Constants = true;
        self::$BUNDLE_SYMBOLICNAME = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
}

<<__DynamicallyCallable>>
function jclinit_Constants(): void {
    \org\osgi\framework\Constants_jstatics::jclinit();
}

