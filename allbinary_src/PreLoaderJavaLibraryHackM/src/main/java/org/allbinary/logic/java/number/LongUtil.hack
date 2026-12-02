// Generated Code Do Not Modify
namespace org\allbinary\logic\java\number;

class LongUtil extends \java\lang\Object_ {
    public static bool $jci_LongUtil = false;

    public static function jclinit(): void {
        if (self::$jci_LongUtil) {
            return;
        }
        self::$jci_LongUtil = true;
    }

    public function initFields_LongUtil(): this {
        return $this;
    }
    public function jinit_LongUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LongUtil();
        return $this;
    }
    public static function fillIn_1(dynamic $end): dynamic {
        $frameStringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        if (($frameStringBuffer->length_0() < \org\allbinary\logic\java\number\LongData::$MAX_LONG_LENGTH)) {
            $commonPhoneStrings = \org\allbinary\string\CommonPhoneStrings::getInstance_0();
            $size = \JR::i32(\org\allbinary\logic\java\number\LongData::$MAX_LONG_LENGTH - $frameStringBuffer->length_0());
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $frameStringBuffer->append_1($commonPhoneStrings->ZERO);
            }
        }
        $frameStringBuffer->append_1($end);
        return $frameStringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LongUtil(): void {
    \org\allbinary\logic\java\number\LongUtil::jclinit();
}

