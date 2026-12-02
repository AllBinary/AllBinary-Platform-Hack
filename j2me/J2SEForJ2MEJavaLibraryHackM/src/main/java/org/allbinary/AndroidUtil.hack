// Generated Code Do Not Modify
namespace org\allbinary;

class AndroidUtil extends \java\lang\Object_ {
    public static bool $jci_AndroidUtil = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidUtil) {
            return;
        }
        self::$jci_AndroidUtil = true;
    }

    public function initFields_AndroidUtil(): this {
        return $this;
    }
    public function jinit_AndroidUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AndroidUtil();
        return $this;
    }
    public static function isMemoryRestrictive_0(): bool {
        return false;
    }
    public static function isAndroid_0(): bool {
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidUtil(): void {
    \org\allbinary\AndroidUtil::jclinit();
}

