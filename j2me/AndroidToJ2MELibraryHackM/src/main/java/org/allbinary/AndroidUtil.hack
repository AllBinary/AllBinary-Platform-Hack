// Generated Code Do Not Modify
namespace org\allbinary;

class AndroidUtil extends \java\lang\Object_ {
    public static bool $jci_AndroidUtil = false;
    public static dynamic $NULL_ACTIVITY = null;
    public static int $version = 0;

    public static function jclinit(): void {
        if (self::$jci_AndroidUtil) {
            return;
        }
        self::$jci_AndroidUtil = true;
        self::$NULL_ACTIVITY = (new \android\app\Activity())->jinit_Activity_0();
        self::$version = \java\lang\Integer::parseInt_1(\android\os\Build::$VERSION->SDK);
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
        if ((self::$version < 30)) {
            return true;
        }
        return false;
    }
    public static function isAndroid_0(): bool {
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidUtil(): void {
    \org\allbinary\AndroidUtil::jclinit();
}

