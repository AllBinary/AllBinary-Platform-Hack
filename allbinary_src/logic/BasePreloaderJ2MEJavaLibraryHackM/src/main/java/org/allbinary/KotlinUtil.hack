// Generated Code Do Not Modify
namespace org\allbinary;

class KotlinUtil extends \java\lang\Object_ {
    public static bool $jci_KotlinUtil = false;

    public static function jclinit(): void {
        if (self::$jci_KotlinUtil) {
            return;
        }
        self::$jci_KotlinUtil = true;
    }

    public function initFields_KotlinUtil(): this {
        return $this;
    }

    public function jinit_KotlinUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_KotlinUtil();
        return $this;
    }
    public static function isKotlin_0(): bool {
        return false;
    }
    public static function getShortName_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
}

<<__DynamicallyCallable>>
function jclinit_KotlinUtil(): void {
    \org\allbinary\KotlinUtil::jclinit();
}

