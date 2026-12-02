// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt\jcehelper;

class NoCrypt extends \java\lang\Object_ implements \org\allbinary\init\crypt\jcehelper\CryptInterface {
    public static bool $jci_NoCrypt = false;

    public static function jclinit(): void {
        if (self::$jci_NoCrypt) {
            return;
        }
        self::$jci_NoCrypt = true;
    }

    public function initFields_NoCrypt(): this {
        return $this;
    }

    public function jinit_NoCrypt_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NoCrypt();
        return $this;
    }
    public function encrypt_1(dynamic $array): dynamic {
        return $array;
    }
    public function decrypt_1(dynamic $array): dynamic {
        return $array;
    }
}

<<__DynamicallyCallable>>
function jclinit_NoCrypt(): void {
    \org\allbinary\logic\system\security\crypt\jcehelper\NoCrypt::jclinit();
}

