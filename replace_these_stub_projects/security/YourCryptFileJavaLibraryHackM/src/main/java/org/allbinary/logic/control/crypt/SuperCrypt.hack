// Generated Code Do Not Modify
namespace org\allbinary\logic\control\crypt;

class SuperCrypt extends \java\lang\Object_ {
    public static bool $jci_SuperCrypt = false;
    public static int $KEYMAX = 0;

    public static function jclinit(): void {
        if (self::$jci_SuperCrypt) {
            return;
        }
        self::$jci_SuperCrypt = true;
    }

    public function initFields_SuperCrypt(): this {
        return $this;
    }
    public function jinit_SuperCrypt_1(int $key): this {
        $this->jinit_Object_0();
        $this->initFields_SuperCrypt();
        return $this;
    }
    public function encrypt_1(dynamic $value): dynamic {
        return null;
    }
    public function decrypt_1(dynamic $value): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_SuperCrypt(): void {
    \org\allbinary\logic\control\crypt\SuperCrypt::jclinit();
}

