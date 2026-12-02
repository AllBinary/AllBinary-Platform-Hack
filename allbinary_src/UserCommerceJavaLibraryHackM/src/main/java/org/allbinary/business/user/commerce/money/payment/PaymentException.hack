// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment;

class PaymentException extends \java\lang\Exception {
    public static bool $jci_PaymentException = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentException) {
            return;
        }
        self::$jci_PaymentException = true;
    }

    public function initFields_PaymentException(): this {
        return $this;
    }
    public function jinit_PaymentException_1(dynamic $error): this {
        $this->jinit_Exception_1($error);
        $this->initFields_PaymentException();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentException(): void {
    \org\allbinary\business\user\commerce\money\payment\PaymentException::jclinit();
}

