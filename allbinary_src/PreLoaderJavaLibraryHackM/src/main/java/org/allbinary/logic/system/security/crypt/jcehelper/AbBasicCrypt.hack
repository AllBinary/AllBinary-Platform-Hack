// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt\jcehelper;

class AbBasicCrypt extends \java\lang\Object_ implements \org\allbinary\init\crypt\jcehelper\CryptInterface {
    public dynamic $cipher = null;
    public dynamic $secretKey = null;
    public dynamic $algorithm = null;
    public dynamic $key = null;
    public static bool $jci_AbBasicCrypt = false;

    public static function jclinit(): void {
        if (self::$jci_AbBasicCrypt) {
            return;
        }
        self::$jci_AbBasicCrypt = true;
    }

    public function initFields_AbBasicCrypt(): this {
        return $this;
    }
    public function jinit_AbBasicCrypt_2(dynamic $algorithm, dynamic $key): this {
        $this->jinit_Object_0();
        $this->initFields_AbBasicCrypt();
        try {
            $this->algorithm = $algorithm;
            $this->key = \JS::getBytes_0($key);
            $this->init_0();
        } catch (\Throwable $jxN66771) {
            $jcN66771 = \JR::caught($jxN66771);
            if (($jcN66771 is \java\lang\Exception)) {
                $e = $jcN66771;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, 'AbCrypt(alg,key)', $e);
            } else {
                throw $jxN66771;
            }
        }
        return $this;
    }
    public function init_0(): void {
        try {
            $sunJce = (new \com\sun\crypto\provider\SunJCE())->jinit_SunJCE_0();
            \java\security\Security::addProvider_1($sunJce);
            $keySpec = \org\allbinary\logic\system\security\crypt\jcehelper\KeySpecFactory::getInstance_0()->getInstance_2($this->algorithm, $this->key);
            $keyFactory = \javax\crypto\SecretKeyFactory::getInstance_1($this->algorithm);
            $this->secretKey = $keyFactory->generateSecret_1($keySpec);
            $this->cipher = \javax\crypto\Cipher::getInstance_1($this->algorithm);
        } catch (\Throwable $jxN67060) {
            $jcN67060 = \JR::caught($jxN67060);
            if (($jcN67060 is \java\lang\Exception)) {
                $e = $jcN67060;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('init Failed', $this, $commonStrings->INIT, $e);
            } else {
                throw $jxN67060;
            }
        }
    }
    public function encrypt_1(dynamic $array): dynamic {
        try {
            $this->cipher->init_2(\javax\crypto\Cipher::$ENCRYPT_MODE, $this->secretKey);
            $ivArray = $this->secretKey->getEncoded_0();
            $encrypted = $this->cipher->doFinal_1($array);
            $result = \JR::newArray(\JR::i32(\JR::alen($ivArray) + \JR::alen($encrypted)), 0);
            \org\allbinary\logic\communication\log\PreLogUtil::put_3(('ivArray Length: ' . (\JR::alen($ivArray))), $this, 'encrypt');
            $index = 0;
            for (; ($index < \JR::alen($ivArray)); $index = \JR::i32($index + 1)) {
                $result->a[$index] = $ivArray->a[$index];
            }
            $index = 0;
            for (; ($index < \JR::alen($encrypted)); $index = \JR::i32($index + 1)) {
                $result->a[\JR::i32($index + \JR::alen($ivArray))] = $encrypted->a[$index];
            }
            return $result;
        } catch (\Throwable $jxN67536) {
            $jcN67536 = \JR::caught($jxN67536);
            if (($jcN67536 is \java\lang\Exception)) {
                $e = $jcN67536;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('Encrypt Failed', $this, 'encrypt', $e);
            return null;
            } else {
                throw $jxN67536;
            }
        }
    }
    public function decrypt_1(dynamic $array): dynamic {
        try {
            $this->cipher->init_2(\javax\crypto\Cipher::$DECRYPT_MODE, $this->secretKey);
            $ivArray = \JR::newArray(8, 0);
            $index = 0;
            for (; ($index < 8); $index = \JR::i32($index + 1)) {
                $ivArray->a[$index] = $array->a[$index];
            }
            \org\allbinary\logic\communication\log\PreLogUtil::put_3(('ivArray Length: ' . (\JR::alen($ivArray))), $this, 'encrypt');
            $result = \JR::newArray(\JR::i32(\JR::alen($array) - \JR::alen($ivArray)), 0);
            $index = \JR::alen($ivArray);
            for (; ($index < \JR::alen($array)); $index = \JR::i32($index + 1)) {
                $result->a[\JR::i32($index - \JR::alen($ivArray))] = $array->a[$index];
            }
            $decrypted = $this->cipher->doFinal_1($result);
            return $result;
        } catch (\Throwable $jxN68281) {
            $jcN68281 = \JR::caught($jxN68281);
            if (($jcN68281 is \java\lang\Exception)) {
                $e = $jcN68281;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4('decrypt Failed', $this, 'decrypt', $e);
            return null;
            } else {
                throw $jxN68281;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbBasicCrypt(): void {
    \org\allbinary\logic\system\security\crypt\jcehelper\AbBasicCrypt::jclinit();
}

