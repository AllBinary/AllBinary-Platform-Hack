// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security;

class AbCryptUtil extends \java\lang\Object_ {
    public dynamic $streamUtil = null;
    public static bool $jci_AbCryptUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AbCryptUtil) {
            return;
        }
        self::$jci_AbCryptUtil = true;
        self::$instance = (new \org\allbinary\logic\system\security\AbCryptUtil())->jinit_AbCryptUtil_0();
    }

    public function initFields_AbCryptUtil(): this {
        $this->streamUtil = \org\allbinary\logic\io\StreamUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AbCryptUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AbCryptUtil();
        return $this;
    }
    public function decrypt_2(dynamic $inputStream, dynamic $key): dynamic {
        $outputStream = \JR::nul();
        try {
            $outputStream = $this->streamUtil->get_3($inputStream, (new \java\io\ByteArrayOutputStream())->jinit_ByteArrayOutputStream_0(), \JR::newArray(16384, 0));
            $abCrypt = (new \org\allbinary\logic\system\security\crypt\jcehelper\AbCrypt())->jinit_AbCrypt_1(\org\allbinary\logic\system\security\crypt\jcehelper\KeySpecFactory::getInstance_0()->DESEDE);
            $abCrypt->init_1($key);
            return $abCrypt->decrypt_1($outputStream->toByteArray_0());
        } finally {
            $this->streamUtil->close_1($outputStream);
            $this->streamUtil->close_1($inputStream);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbCryptUtil(): void {
    \org\allbinary\logic\system\security\AbCryptUtil::jclinit();
}

