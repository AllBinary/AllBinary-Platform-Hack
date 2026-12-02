// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway;

class PaymentGatewayEncryptedMapping extends \java\lang\Object_ implements \org\allbinary\data\tables\TableMappingInterface {
    public dynamic $paymentGatewayInterface = null;
    public static bool $jci_PaymentGatewayEncryptedMapping = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayEncryptedMapping) {
            return;
        }
        self::$jci_PaymentGatewayEncryptedMapping = true;
    }

    public function initFields_PaymentGatewayEncryptedMapping(): this {
        return $this;
    }
    public function jinit_PaymentGatewayEncryptedMapping_1(dynamic $paymentGatewayInterface): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentGatewayEncryptedMapping();
        $this->paymentGatewayInterface = $paymentGatewayInterface;
        return $this;
    }
    public function toHashMap_0(): dynamic {
        return $this->paymentGatewayInterface->toHashMap_1(true);
    }
    public function toVector_0(): dynamic {
        return $this->paymentGatewayInterface->toVector_1(true);
    }
    public function getKey_0(): dynamic {
        return $this->paymentGatewayInterface->getKey_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayEncryptedMapping(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\PaymentGatewayEncryptedMapping::jclinit();
}

