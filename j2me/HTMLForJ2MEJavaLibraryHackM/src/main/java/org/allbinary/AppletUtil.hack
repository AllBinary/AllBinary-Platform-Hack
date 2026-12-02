// Generated Code Do Not Modify
namespace org\allbinary;

class AppletUtil extends \java\lang\Object_ {
    public static bool $jci_AppletUtil = false;

    public static function jclinit(): void {
        if (self::$jci_AppletUtil) {
            return;
        }
        self::$jci_AppletUtil = true;
    }

    public function initFields_AppletUtil(): this {
        return $this;
    }
    public function jinit_AppletUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AppletUtil();
        return $this;
    }
    public static function isAppletLoader_1(dynamic $anyType): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_AppletUtil(): void {
    \org\allbinary\AppletUtil::jclinit();
}

