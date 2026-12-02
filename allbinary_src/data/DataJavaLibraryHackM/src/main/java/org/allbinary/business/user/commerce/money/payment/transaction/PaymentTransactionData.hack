// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\transaction;

class PaymentTransactionData extends \java\lang\Object_ {
    public static bool $jci_PaymentTransactionData = false;
    public static dynamic $NAME = 'PAYMENTTRANSACTION_NAME';

    public static function jclinit(): void {
        if (self::$jci_PaymentTransactionData) {
            return;
        }
        self::$jci_PaymentTransactionData = true;
    }

    public function initFields_PaymentTransactionData(): this {
        return $this;
    }
    public function jinit_PaymentTransactionData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentTransactionData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTransactionData(): void {
    \org\allbinary\business\user\commerce\money\payment\transaction\PaymentTransactionData::jclinit();
}

