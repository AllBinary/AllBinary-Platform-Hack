// Generated Code Do Not Modify
namespace org\allbinary\logic\control\crypt\jcehelper;

class AbCrypt extends \java\lang\Object_ {
    public static bool $jci_AbCrypt = false;

    public static function jclinit(): void {
        if (self::$jci_AbCrypt) {
            return;
        }
        self::$jci_AbCrypt = true;
    }

    public function initFields_AbCrypt(): this {
        return $this;
    }
    public function jinit_AbCrypt_2(dynamic $algorithm, dynamic $key): this {
        $this->jinit_Object_0();
        $this->initFields_AbCrypt();
        return $this;
    }
    public function encrypt_1(dynamic $array): dynamic {
        return null;
    }
    public function decrypt_1(dynamic $array): dynamic {
        return null;
    }
    public function mutilate_1(dynamic $array): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbCrypt(): void {
    \org\allbinary\logic\control\crypt\jcehelper\AbCrypt::jclinit();
}

