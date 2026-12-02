// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt\jcehelper;

class AbCrypt extends \java\lang\Object_ implements \org\allbinary\init\crypt\jcehelper\CryptInterface {
    public dynamic $tsUtil = null;
    public dynamic $secretComposite = null;
    public dynamic $algorithm = null;
    public static bool $jci_AbCrypt = false;

    public static function jclinit(): void {
        if (self::$jci_AbCrypt) {
            return;
        }
        self::$jci_AbCrypt = true;
    }

    public function initFields_AbCrypt(): this {
        $this->tsUtil = \org\allbinary\TsUtil::getInstance_0();
        $this->secretComposite = \org\allbinary\logic\system\security\crypt\jcehelper\BaseSecretComposite::$NULL_SECRET_COMPOSITE;
        return $this;
    }
    public function jinit_AbCrypt_1(dynamic $algorithm): this {
        $this->jinit_Object_0();
        $this->initFields_AbCrypt();
        $this->algorithm = $algorithm;
        return $this;
    }
    public function init_1(dynamic $keyAsString): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            try {
                \java\security\Security::addProvider_1((new \org\bouncycastle\jce\provider\BouncyCastleProvider())->jinit_BouncyCastleProvider_0());
            } catch (\Throwable $jxN67524) {
                $jcN67524 = \JR::caught($jxN67524);
                if (($jcN67524 is \java\lang\Exception)) {
                    $e = $jcN67524;
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, $commonStrings->INIT, $e);
                } else {
                    throw $jxN67524;
                }
            }
            $key = $this->tsUtil->getByteArray_1($keyAsString);
            $keySpec = \org\allbinary\logic\system\security\crypt\jcehelper\KeySpecFactory::getInstance_0()->getInstance_2($this->algorithm, $key);
            $keyFactory = \javax\crypto\SecretKeyFactory::getInstance_1($this->algorithm);
            $secretKey = $keyFactory->generateSecret_1($keySpec);
            $cipher = \javax\crypto\Cipher::getInstance_1($this->algorithm);
            $this->secretComposite = (new \org\allbinary\logic\system\security\crypt\jcehelper\SecretComposite())->jinit_SecretComposite_3($secretKey, $cipher, $key);
        } catch (\Throwable $jxN67516) {
            $jcN67516 = \JR::caught($jxN67516);
            if (($jcN67516 is \java\lang\Exception)) {
                $e = $jcN67516;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('init Failed', $this, $commonStrings->INIT, $e);
            } else {
                throw $jxN67516;
            }
        }
    }
    public function encrypt_1(dynamic $array): dynamic {
        try {
            return $this->secretComposite->encrypt_1($array);
        } catch (\Throwable $jxN68209) {
            $jcN68209 = \JR::caught($jxN68209);
            if (($jcN68209 is \java\lang\Exception)) {
                $e = $jcN68209;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('Encrypt Failed', $this, 'encrypt', $e);
            return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
            } else {
                throw $jxN68209;
            }
        }
    }
    public function decrypt_1(dynamic $array): dynamic {
        try {
            return $this->secretComposite->decrypt_1($array);
        } catch (\Throwable $jxN68434) {
            $jcN68434 = \JR::caught($jxN68434);
            if (($jcN68434 is \java\lang\Exception)) {
                $e = $jcN68434;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('decrypt Failed', $this, 'decrypt', $e);
            return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
            } else {
                throw $jxN68434;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbCrypt(): void {
    \org\allbinary\logic\system\security\crypt\jcehelper\AbCrypt::jclinit();
}

