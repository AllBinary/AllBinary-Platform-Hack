// Generated Code Do Not Modify
namespace org\allbinary;

class J2MEUtil extends \java\lang\Object_ {
    public static bool $jci_J2MEUtil = false;

    public static function jclinit(): void {
        if (self::$jci_J2MEUtil) {
            return;
        }
        self::$jci_J2MEUtil = true;
    }

    public function initFields_J2MEUtil(): this {
        return $this;
    }
    public function jinit_J2MEUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_J2MEUtil();
        return $this;
    }
    public static function isJ2ME_0(): bool {
        return false;
    }
    public static function isJ2SE_0(): bool {
        return false;
    }
    public static function isHTML_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_J2MEUtil(): void {
    \org\allbinary\J2MEUtil::jclinit();
}

