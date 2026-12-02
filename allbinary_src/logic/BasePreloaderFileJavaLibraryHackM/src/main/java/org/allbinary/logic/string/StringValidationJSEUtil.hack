// Generated Code Do Not Modify
namespace org\allbinary\logic\string;

class StringValidationJSEUtil extends \java\lang\Object_ {
    public static bool $jci_StringValidationJSEUtil = false;

    public static function jclinit(): void {
        if (self::$jci_StringValidationJSEUtil) {
            return;
        }
        self::$jci_StringValidationJSEUtil = true;
    }

    public function initFields_StringValidationJSEUtil(): this {
        return $this;
    }
    public function jinit_StringValidationJSEUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StringValidationJSEUtil();
        return $this;
    }
    public static function isBlank_1(dynamic $string): bool {
        $len = \JS::length_0($string);
        $i = 0;
        for (; ($i < $len); $i = \JR::i32($i + 1)) {
            $c = \JS::charAt_1($string, $i);
            if ((\java\lang\Character::isWhitespace_1($c) == false)) {
                return false;
            }
        }
        return true;
    }
}

<<__DynamicallyCallable>>
function jclinit_StringValidationJSEUtil(): void {
    \org\allbinary\logic\string\StringValidationJSEUtil::jclinit();
}

