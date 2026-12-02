// Generated Code Do Not Modify
namespace org\allbinary\globals;

class URLGLOBALS extends \java\lang\Object_ {
    public static bool $jci_URLGLOBALS = false;
    public static dynamic $urlGlobalsInterface = null;

    public static function jclinit(): void {
        if (self::$jci_URLGLOBALS) {
            return;
        }
        self::$jci_URLGLOBALS = true;
        self::$urlGlobalsInterface = \org\allbinary\globals\AppUrlGlobals::$NULL_APP_URL_GLOBALS;
    }

    public function initFields_URLGLOBALS(): this {
        return $this;
    }

    public function jinit_URLGLOBALS_0(): this {
        $this->jinit_Object_0();
        $this->initFields_URLGLOBALS();
        return $this;
    }
    public static function init_1(dynamic $urlGlobalsInterface): void {
        self::$urlGlobalsInterface = $urlGlobalsInterface;
    }
    public static function isTestingMode_0(): bool {
        return self::$urlGlobalsInterface->isTestingMode_0();
    }
    public static function getWebappPath_0(): dynamic {
        return self::$urlGlobalsInterface->getWebappPath_0();
    }
    public static function getTestHtmlPath_0(): dynamic {
        return self::$urlGlobalsInterface->getTestHtmlPath_0();
    }
    public static function getMainPath_0(): dynamic {
        return self::$urlGlobalsInterface->getMainPath_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_URLGLOBALS(): void {
    \org\allbinary\globals\URLGLOBALS::jclinit();
}

