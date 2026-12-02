// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway;

class PaymentGatewaysData extends \java\lang\Object_ {
    public static bool $jci_PaymentGatewaysData = false;
    public static dynamic $NAME = 'PAYMENTGATEWAYS_NAME';

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewaysData) {
            return;
        }
        self::$jci_PaymentGatewaysData = true;
    }

    public function initFields_PaymentGatewaysData(): this {
        return $this;
    }
    public function jinit_PaymentGatewaysData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentGatewaysData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewaysData(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewaysData::jclinit();
}

