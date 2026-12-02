// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway\transaction;

class PaymentTransactionKeys extends \java\lang\Object_ {
    public dynamic $key = null;
    public static bool $jci_PaymentTransactionKeys = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentTransactionKeys) {
            return;
        }
        self::$jci_PaymentTransactionKeys = true;
    }

    public function initFields_PaymentTransactionKeys(): this {
        return $this;
    }
    public function jinit_PaymentTransactionKeys_1(dynamic $value): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentTransactionKeys();
        $this->key = $value;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->key;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTransactionKeys(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\transaction\PaymentTransactionKeys::jclinit();
}

