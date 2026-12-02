// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class AuthorizationType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_AuthorizationType = false;

    public static function jclinit(): void {
        if (self::$jci_AuthorizationType) {
            return;
        }
        self::$jci_AuthorizationType = true;
    }

    public function initFields_AuthorizationType(): this {
        return $this;
    }
    public function jinit_AuthorizationType_1(dynamic $name): this {
        $this->jinit_Object_0();
        $this->initFields_AuthorizationType();
        $this->name = $name;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_AuthorizationType(): void {
    \org\allbinary\business\user\commerce\money\payment\types\AuthorizationType::jclinit();
}

