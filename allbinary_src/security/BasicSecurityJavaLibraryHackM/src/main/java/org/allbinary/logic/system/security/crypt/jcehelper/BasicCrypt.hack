// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt\jcehelper;

class BasicCrypt extends \java\lang\Object_ implements \org\allbinary\init\crypt\jcehelper\CryptInterface {
    public dynamic $byteUtil = null;
    public dynamic $key = null;
    public static bool $jci_BasicCrypt = false;

    public static function jclinit(): void {
        if (self::$jci_BasicCrypt) {
            return;
        }
        self::$jci_BasicCrypt = true;
    }

    public function initFields_BasicCrypt(): this {
        $this->byteUtil = \org\allbinary\logic\java\byteutil\ByteUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicCrypt_1(dynamic $keyAsString): this {
        $this->jinit_Object_0();
        $this->initFields_BasicCrypt();
        $key = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
        try {
            $key = \org\allbinary\TsUtil::getInstance_0()->getByteArray_1($keyAsString);
        } catch (\Throwable $jxN67036) {
            $jcN67036 = \JR::caught($jxN67036);
            if (($jcN67036 is \java\lang\Exception)) {
                $e = $jcN67036;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, 'AbCrypt(alg,key)', $e);
            } else {
                throw $jxN67036;
            }
        }
        $this->key = $key;
        return $this;
    }
    public function encrypt_1(dynamic $array): dynamic {
        try {
            return $this->mutilate_1($array);
        } catch (\Throwable $jxN67309) {
            $jcN67309 = \JR::caught($jxN67309);
            if (($jcN67309 is \java\lang\Exception)) {
                $e = $jcN67309;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('Encrypt Failed', $this, 'encrypt', $e);
            return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
            } else {
                throw $jxN67309;
            }
        }
    }
    public function decrypt_1(dynamic $array): dynamic {
        try {
            return $this->mutilate_1($array);
        } catch (\Throwable $jxN67526) {
            $jcN67526 = \JR::caught($jxN67526);
            if (($jcN67526 is \java\lang\Exception)) {
                $e = $jcN67526;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('decrypt Failed', $this, 'decrypt', $e);
            return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
            } else {
                throw $jxN67526;
            }
        }
    }
    public function mutilate_1(dynamic $array): dynamic {
        $value = 0;
        $index = 0;
        for (; ($index < \JR::alen($this->key)); $index = \JR::i32($index + 1)) {
            $value = $this->key->a[$index];
            $array = $this->byteUtil->xor_2($array, $value);
        }
        return $array;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicCrypt(): void {
    \org\allbinary\logic\system\security\crypt\jcehelper\BasicCrypt::jclinit();
}

