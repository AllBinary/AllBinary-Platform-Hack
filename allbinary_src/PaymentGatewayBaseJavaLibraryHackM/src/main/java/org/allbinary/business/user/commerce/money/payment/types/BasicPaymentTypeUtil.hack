// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\types;

class BasicPaymentTypeUtil extends \java\lang\Object_ {
    public dynamic $paymentTypeVector = null;
    public static bool $jci_BasicPaymentTypeUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicPaymentTypeUtil) {
            return;
        }
        self::$jci_BasicPaymentTypeUtil = true;
        self::$instance = (new \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil())->jinit_BasicPaymentTypeUtil_0();
    }

    public function initFields_BasicPaymentTypeUtil(): this {
        $this->paymentTypeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicPaymentTypeUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicPaymentTypeUtil();
        return $this;
    }
    public function add_1(dynamic $paymentType): void {
        $this->paymentTypeVector->add_1($paymentType);
    }
    public function get_1(dynamic $paymentTypeString): dynamic {
        $size = $this->paymentTypeVector->size_0();
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $paymentType = $this->paymentTypeVector->get_1($i);
            if ((\JS::compareTo_1($paymentType->getName_0(), $paymentTypeString) == 0)) {
                return $paymentType;
            }
        }
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Unknown PaymentType: ' . \JR::s($paymentTypeString))));
    }
    public function isContain_1(dynamic $paymentType): bool {
        return $this->paymentTypeVector->contains_1($paymentType);
    }
    public function difference_1(dynamic $a_PaymentTypeVector): dynamic {
        $diff = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = $this->paymentTypeVector->size_0();
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $paymentType = $this->paymentTypeVector->get_1($i);
            if ((!$a_PaymentTypeVector->contains_1($paymentType))) {
                $diff->add_1($paymentType);
            }
        }
        return $diff;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicPaymentTypeUtil(): void {
    \org\allbinary\business\user\commerce\money\payment\types\BasicPaymentTypeUtil::jclinit();
}

