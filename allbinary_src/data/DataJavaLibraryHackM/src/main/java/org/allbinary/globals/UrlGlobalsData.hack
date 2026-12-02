// Generated Code Do Not Modify
namespace org\allbinary\globals;

class UrlGlobalsData extends \java\lang\Object_ {
    public static bool $jci_UrlGlobalsData = false;
    public static dynamic $NAME = 'URLGLOBALS_NAME';
    public static dynamic $WEBAPPPATH = 'URLGLOBALS_WEBAPPPATH';
    public static dynamic $TESTINGMODE = 'URLGLOBALS_TESTINGMODE';
    public static dynamic $TESTINGHTMLPATH = 'URLGLOBALS_TESTINGHTMLPATH';
    public static dynamic $MAINPATH = 'URLGLOBALS_MAINPATH';

    public static function jclinit(): void {
        if (self::$jci_UrlGlobalsData) {
            return;
        }
        self::$jci_UrlGlobalsData = true;
    }

    public function initFields_UrlGlobalsData(): this {
        return $this;
    }
    public function jinit_UrlGlobalsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UrlGlobalsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_UrlGlobalsData(): void {
    \org\allbinary\globals\UrlGlobalsData::jclinit();
}

