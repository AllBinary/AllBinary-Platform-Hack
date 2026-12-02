// Generated Code Do Not Modify
namespace admin\tags;

class PaymentTransactionTag extends \admin\tags\TableTag {
    public static bool $jci_PaymentTransactionTag = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentTransactionTag) {
            return;
        }
        self::$jci_PaymentTransactionTag = true;
    }

    public function initFields_PaymentTransactionTag(): this {
        return $this;
    }
    public function jinit_PaymentTransactionTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_PaymentTransactionTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\PaymentTransactionHelperFactory())->jinit_PaymentTransactionHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\PaymentTransactionHelperFactory())->jinit_PaymentTransactionHelperFactory_0());
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTransactionTag(): void {
    \admin\tags\PaymentTransactionTag::jclinit();
}

