// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment;

class PaymentData extends \java\lang\Object_ {
    public static bool $jci_PaymentData = false;
    public static int $MIN = 4;
    public static int $MAX = 19;
    public static dynamic $ADDNEW = 'Add New Payment';
    public static dynamic $VIEW = 'View Payment';
    public static dynamic $SELECT = 'Select Payment';
    public static dynamic $CHANGE = 'Change Payment';
    public static dynamic $PAYMENT = 'PAYMENT';
    public static dynamic $METHOD = 'PAYMENT_METHOD';
    public static dynamic $ID = 'PAYMENT_ID';
    public static dynamic $NUMBER = 'PAYMENT_NUMBER';
    public static dynamic $NAME = 'PAYMENT_NAME';
    public static dynamic $TYPE = 'PAYMENT_TYPE';
    public static dynamic $EXPIRATION = 'PAYMENT_EXPIRATION';
    public static dynamic $TENDERTYPE = 'PAYMENT_TENDERTYPE';
    public static dynamic $TRANSACTIONTYPE = 'PAYMENT_TRANSACTIONTYPE';
    public static dynamic $ABA = 'PAYMENT_ABA';
    public static dynamic $ACCOUNT = 'PAYMENT_ACCOUNT';
    public static dynamic $ACCOUNTTYPE = 'PAYMENT_ACCOUNTTYPE';
    public static dynamic $AUTHORIZATIONCODE = 'PAYMENT_AUTHORIZATIONCODE';
    public static dynamic $CHECKNUMBER = 'PAYMENT_CHECKNUMBER';
    public static dynamic $CHECKTYPE = 'PAYMENT_CHECKTYPE';
    public static dynamic $DRIVERSLICENSE = 'PAYMENT_DRIVERSLICENSE';
    public static dynamic $MAGNETICINKCHECKREADER = 'PAYMENT_MAGNETICINKCHECKREADER';

    public static function jclinit(): void {
        if (self::$jci_PaymentData) {
            return;
        }
        self::$jci_PaymentData = true;
    }

    public function initFields_PaymentData(): this {
        return $this;
    }

    public function jinit_PaymentData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaymentData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentData(): void {
    \org\allbinary\business\user\commerce\money\payment\PaymentData::jclinit();
}

