// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt;

class DatabaseEncoder extends \java\lang\Object_ {
    public static bool $jci_DatabaseEncoder = false;

    public static function jclinit(): void {
        if (self::$jci_DatabaseEncoder) {
            return;
        }
        self::$jci_DatabaseEncoder = true;
    }

    public function initFields_DatabaseEncoder(): this {
        return $this;
    }
    public function jinit_DatabaseEncoder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DatabaseEncoder();
        return $this;
    }
    public static function encode_1(dynamic $value): dynamic {
        try {
            $array = $value;
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $index = 0;
            for (; ($index < \JR::alen($array)); $index = \JR::i32($index + 1)) {
                $stringBuffer->append_1(\JN::toString_0(\JR::box('Byte', $array->a[$index])));
                if (($index < \JR::i32(\JR::alen($array) - 1))) {
                    $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
                }
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN69066) {
            $jcN69066 = \JR::caught($jxN69066);
            if (($jcN69066 is \java\lang\Exception)) {
                $e = $jcN69066;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, 'DatabaseEncoder', 'decode', $e);
            return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            } else {
                throw $jxN69066;
            }
        }
    }
    public static function decode_1(dynamic $value): dynamic {
        try {
            $tokenizer = (new \org\allbinary\logic\string\tokens\Tokenizer())->jinit_Tokenizer_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
            $vector = $tokenizer->getTokensFromString_2($value, (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
            $size = $vector->size_0();
            $decode = \JR::newArray($size, 0);
            $byteOfData = \JR::nul();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $byteOfData = $vector->objectArray->a[$index];
                $decode->a[$index] = \java\lang\Byte::parseByte_1($byteOfData);
            }
            return $decode;
        } catch (\Throwable $jxN69651) {
            $jcN69651 = \JR::caught($jxN69651);
            if (($jcN69651 is \java\lang\Exception)) {
                $e = $jcN69651;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putSE_4($commonStrings->EXCEPTION, 'DatabaseEncoder', 'decode', $e);
            return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
            } else {
                throw $jxN69651;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DatabaseEncoder(): void {
    \org\allbinary\logic\system\security\crypt\DatabaseEncoder::jclinit();
}

