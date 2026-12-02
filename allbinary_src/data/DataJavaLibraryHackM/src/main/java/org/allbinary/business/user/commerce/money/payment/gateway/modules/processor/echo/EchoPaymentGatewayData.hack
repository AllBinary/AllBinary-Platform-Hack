// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo;

class EchoPaymentGatewayData extends \java\lang\Object_ {
    public static bool $jci_EchoPaymentGatewayData = false;
    public static dynamic $TRANSACTION_TYPE = 'transaction_type';
    public static dynamic $MERCHANT_ECHO_ID = 'merchant_echo_id';
    public static dynamic $ORDER_TYPE = 'order_type';
    public static dynamic $MERCHANT_PIN = 'merchant_pin';
    public static dynamic $ISP_ECHO_ID = 'isp_echo_id';
    public static dynamic $ISP_PIN = 'isp_pin';
    public static dynamic $BILLING_IP_ADDRESS = 'billing_ip_address';
    public static dynamic $MERCHANT_EMAIL = 'merchant_email';
    public static dynamic $AUTHORIZATION = 'authorization';
    public static dynamic $BILLING_PREFIX = 'billing_prefix';
    public static dynamic $BILLING_NAME = 'billing_name';
    public static dynamic $BILLING_FIRST_NAME = 'billing_first_name';
    public static dynamic $BILLING_LAST_NAME = 'billing_last_name';
    public static dynamic $BILLING_COMPANY_NAME = 'billing_company_name';
    public static dynamic $BILLING_ADDRESS1 = 'billing_address1';
    public static dynamic $BILLING_ADDRESS2 = 'billing_address2';
    public static dynamic $BILLING_CITY = 'billing_city';
    public static dynamic $BILLING_STATE = 'billing_state';
    public static dynamic $BILLING_ZIP = 'billing_zip';
    public static dynamic $BILLING_COUNTRY = 'billing_country';
    public static dynamic $BILLING_PHONE = 'billing_phone';
    public static dynamic $BILLING_FAX = 'billing_fax';
    public static dynamic $BILLING_EMAIL = 'billing_email';
    public static dynamic $CC_NUMBER = 'cc_number';
    public static dynamic $CCEXP_MONTH = 'ccexp_month';
    public static dynamic $CCEXP_YEAR = 'ccexp_year';
    public static dynamic $CNP_RECURRING = 'cnp_recurring';
    public static dynamic $cnp_security = 'cnp_security';
    public static dynamic $COUNTER = 'counter';
    public static dynamic $DEBUG = 'debug';
    public static dynamic $EC_ACCOUNT = 'ec_account';
    public static dynamic $EC_ACCOUNT_TYPE = 'ec_account_type';
    public static dynamic $EC_ADDRESS1 = 'ec_address1';
    public static dynamic $EC_ADDRESS2 = 'ec_address2';
    public static dynamic $EC_BANK_NAME = 'ec_bank_name';
    public static dynamic $EC_CITY = 'ec_city';
    public static dynamic $EC_EMAIL = 'ec_email';
    public static dynamic $EC_FIRST_NAME = 'ec_first_name';
    public static dynamic $EC_ID_COUNTRY = 'ec_id_country';
    public static dynamic $EC_ID_EXP_MM = 'ec_id_exp_mm';
    public static dynamic $EC_ID_EXP_DD = 'ec_id_exp_dd';
    public static dynamic $EC_ID_EXP_YY = 'ec_id_exp_yy';
    public static dynamic $EC_ID_NUMBER = 'ec_id_number';
    public static dynamic $EC_ID_STATE = 'ec_id_state';
    public static dynamic $EC_ID_TYPE = 'ec_id_type';
    public static dynamic $EC_LAST_NAME = 'ec_last_name';
    public static dynamic $EC_BUSINESS_NAME = 'ec_BUSINESS_NAME';
    public static dynamic $EC_LICENSE_NUMBER = 'ec_LICENSE_NUMBER';
    public static dynamic $EC_LICENSE_STATE = 'ec_LICENSE_STATE';
    public static dynamic $EC_MERCHANT_REF = 'ec_MERCHANT_REF';
    public static dynamic $EC_NBDS_CODE = 'ec_NBDS_CODE';
    public static dynamic $EC_OTHER_NAME = 'ec_other_name';
    public static dynamic $EC_PAYEE = 'ec_payee';
    public static dynamic $EC_PAYMENT_TYPE = 'ec_payment_type';
    public static dynamic $EC_RT = 'ec_rt';
    public static dynamic $EC_SERIAL_NUMBER = 'ec_serial_number';
    public static dynamic $EC_STATE = 'ec_state';
    public static dynamic $EC_TRANSACTION_DT = 'ec_transaction_dt';
    public static dynamic $EC_ZIP = 'ec_zip';
    public static dynamic $GRAND_TOTAL = 'grand_total';
    public static dynamic $MERCHANT_TRACE_NBR = 'merchant_trace_nbr';
    public static dynamic $ORDER_NUMBER = 'order_number';
    public static dynamic $ORIGINAL_AMOUNT = 'original_amount';
    public static dynamic $ORIGINAL_TRANDATE_MM = 'original_trandate_mm';
    public static dynamic $ORIGINAL_TRANDATE_DD = 'original_trandate_dd';
    public static dynamic $ORIGINAL_TRANDATE_YYYY = 'original_trandate_yyyy';
    public static dynamic $ORIGINAL_REFERENCE = 'original_reference';
    public static dynamic $PRODUCT_DESCRIPTION = 'product_description';
    public static dynamic $PURCHASE_ORDER_NUMBER = 'purchase_order_number';
    public static dynamic $SALES_TAX = 'sales_tax';

    public static function jclinit(): void {
        if (self::$jci_EchoPaymentGatewayData) {
            return;
        }
        self::$jci_EchoPaymentGatewayData = true;
    }

    public function initFields_EchoPaymentGatewayData(): this {
        return $this;
    }
    public function jinit_EchoPaymentGatewayData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EchoPaymentGatewayData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_EchoPaymentGatewayData(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\echo\EchoPaymentGatewayData::jclinit();
}

