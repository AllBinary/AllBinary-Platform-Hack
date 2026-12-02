// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class CreditCardTypeFactory extends \java\lang\Object_ {
    public dynamic $VISA = null;
    public dynamic $MASTERCARD = null;
    public dynamic $DISCOVER = null;
    public dynamic $AMERICANEXPRESS = null;
    public static bool $jci_CreditCardTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_CreditCardTypeFactory) {
            return;
        }
        self::$jci_CreditCardTypeFactory = true;
        self::$instance = (new \org\allbinary\business\user\commerce\money\payment\types\CreditCardTypeFactory())->jinit_CreditCardTypeFactory_0();
    }

    public function initFields_CreditCardTypeFactory(): this {
        $this->VISA = (new \org\allbinary\business\user\commerce\money\payment\types\CreditCardType())->jinit_CreditCardType_1('Visa');
        $this->MASTERCARD = (new \org\allbinary\business\user\commerce\money\payment\types\CreditCardType())->jinit_CreditCardType_1('MasterCard');
        $this->DISCOVER = (new \org\allbinary\business\user\commerce\money\payment\types\CreditCardType())->jinit_CreditCardType_1('Discover');
        $this->AMERICANEXPRESS = (new \org\allbinary\business\user\commerce\money\payment\types\CreditCardType())->jinit_CreditCardType_1('AMX');
        return $this;
    }

    public function jinit_CreditCardTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CreditCardTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_CreditCardTypeFactory(): void {
    \org\allbinary\business\user\commerce\money\payment\types\CreditCardTypeFactory::jclinit();
}

