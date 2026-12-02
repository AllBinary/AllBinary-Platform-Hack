// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class TransactionTypeFactory extends \java\lang\Object_ {
    public dynamic $SALE = null;
    public dynamic $CREDIT = null;
    public dynamic $AUTHORIZATION = null;
    public dynamic $DELAYEDCAPTURE = null;
    public dynamic $VOID = null;
    public dynamic $INQUIRY = null;
    public static bool $jci_TransactionTypeFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TransactionTypeFactory) {
            return;
        }
        self::$jci_TransactionTypeFactory = true;
        self::$instance = (new \org\allbinary\business\user\commerce\money\payment\types\TransactionTypeFactory())->jinit_TransactionTypeFactory_0();
    }

    public function initFields_TransactionTypeFactory(): this {
        $this->SALE = (new \org\allbinary\business\user\commerce\money\payment\types\TransactionType())->jinit_TransactionType_1('Sale');
        $this->CREDIT = (new \org\allbinary\business\user\commerce\money\payment\types\TransactionType())->jinit_TransactionType_1('Credit');
        $this->AUTHORIZATION = (new \org\allbinary\business\user\commerce\money\payment\types\TransactionType())->jinit_TransactionType_1('Authorization');
        $this->DELAYEDCAPTURE = (new \org\allbinary\business\user\commerce\money\payment\types\TransactionType())->jinit_TransactionType_1('Delayed Capture');
        $this->VOID = (new \org\allbinary\business\user\commerce\money\payment\types\TransactionType())->jinit_TransactionType_1('Void');
        $this->INQUIRY = (new \org\allbinary\business\user\commerce\money\payment\types\TransactionType())->jinit_TransactionType_1('Inquiry');
        return $this;
    }

    public function jinit_TransactionTypeFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TransactionTypeFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_TransactionTypeFactory(): void {
    \org\allbinary\business\user\commerce\money\payment\types\TransactionTypeFactory::jclinit();
}

