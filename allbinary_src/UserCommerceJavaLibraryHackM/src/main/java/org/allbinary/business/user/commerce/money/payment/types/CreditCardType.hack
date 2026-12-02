// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class CreditCardType extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_CreditCardType = false;
    public static int $MAXLEN = 19;

    public static function jclinit(): void {
        if (self::$jci_CreditCardType) {
            return;
        }
        self::$jci_CreditCardType = true;
    }

    public function initFields_CreditCardType(): this {
        return $this;
    }
    public function jinit_CreditCardType_1(dynamic $cardType): this {
        $this->jinit_Object_0();
        $this->initFields_CreditCardType();
        $this->name = $cardType;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_CreditCardType(): void {
    \org\allbinary\business\user\commerce\money\payment\types\CreditCardType::jclinit();
}

