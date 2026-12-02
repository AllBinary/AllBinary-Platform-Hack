// Generated Code Do Not Modify
namespace org\allbinary\logic\system\security\crypt\jcehelper;

class BaseSecretComposite extends \java\lang\Object_ {
    public static bool $jci_BaseSecretComposite = false;
    public static dynamic $NULL_SECRET_COMPOSITE = null;

    public static function jclinit(): void {
        if (self::$jci_BaseSecretComposite) {
            return;
        }
        self::$jci_BaseSecretComposite = true;
        self::$NULL_SECRET_COMPOSITE = (new \org\allbinary\logic\system\security\crypt\jcehelper\BaseSecretComposite())->jinit_BaseSecretComposite_0();
    }

    public function initFields_BaseSecretComposite(): this {
        return $this;
    }

    public function jinit_BaseSecretComposite_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseSecretComposite();
        return $this;
    }
    public function encrypt_1(dynamic $array): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
    }
    public function decrypt_1(dynamic $array): dynamic {
        return \org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY;
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseSecretComposite(): void {
    \org\allbinary\logic\system\security\crypt\jcehelper\BaseSecretComposite::jclinit();
}

