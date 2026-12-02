// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\authorizenet;

class AuthorizeNetData extends \java\lang\Object_ {
    public static bool $jci_AuthorizeNetData = false;
    public static dynamic $X_LOGIN = 'x_login';
    public static dynamic $X_TRAN_KEY = 'x_tran_key';
    public static dynamic $X_VERSION = 'x_version';
    public static dynamic $X_TEST_REQUEST = 'x_test_request';
    public static dynamic $X_RELAY_RESPONSE = 'x_relay_response';
    public static dynamic $X_DUPLICATE_WINDOW = 'x_duplicate_window';
    public static dynamic $X_FIRST_NAME = 'x_first_name';
    public static dynamic $X_LAST_NAME = 'x_last_name';
    public static dynamic $X_COMPANY = 'x_company';
    public static dynamic $X_ADDRESS = 'x_address';
    public static dynamic $X_CITY = 'x_city';
    public static dynamic $X_STATE = 'x_state';
    public static dynamic $X_ZIP = 'x_zip';
    public static dynamic $X_COUNTRY = 'x_country';
    public static dynamic $X_PHONE = 'x_phone';
    public static dynamic $X_FAX = 'x_fax';
    public static dynamic $X_CUST_ID = 'x_cust_id';
    public static dynamic $X_CUSTOMER_IP = 'x_customer_ip';
    public static dynamic $X_CUSTOMER_TAX_ID = 'x_customer_tax_id';
    public static dynamic $X_EMAIL_CUSTOMER = 'x_email_customer';
    public static dynamic $X_EMAIL = 'x_email';
    public static dynamic $X_EMAIL_MERCHANT = 'x_email_merchant';
    public static dynamic $X_INVOICE_NUM = 'x_invoice_num';
    public static dynamic $X_DESCRIPTION = 'x_description';
    public static dynamic $X_SHIP_TO_FIRST_NAME = 'x_ship_to_first_name';
    public static dynamic $X_SHIP_TO_LAST_NAME = 'x_ship_to_last_name';
    public static dynamic $X_SHIP_TO_COMPANY = 'x_ship_to_company';
    public static dynamic $X_SHIP_TO_ADDRESS = 'x_ship_to_address';
    public static dynamic $X_SHIP_TO_CITY = 'x_ship_to_city';
    public static dynamic $X_SHIP_TO_STATE = 'x_ship_to_state';
    public static dynamic $X_SHIP_TO_ZIP = 'x_ship_to_zip';
    public static dynamic $X_SHIP_TO_COUNTRY = 'x_ship_to_country';
    public static dynamic $X_AMOUNT = 'x_amount';
    public static dynamic $X_CURRENCY_CODE = 'x_currency_code';
    public static dynamic $X_METHOD = 'x_method';
    public static dynamic $X_TYPE = 'x_type';
    public static dynamic $X_RECURRING_BILLING = 'x_recurring_billing';
    public static dynamic $X_BANK_ABA_CODE = 'x_bank_aba_code';
    public static dynamic $X_BANK_ACCT_NUM = 'x_bank_acct_num';
    public static dynamic $X_BANK_ACCT_TYPE = 'x_bank_acct_type';
    public static dynamic $X_BANK_NAME = 'x_bank_name';
    public static dynamic $X_BANK_ACCT_NAME = 'x_bank_acct_name';
    public static dynamic $X_ECHECK_TYPE = 'x_echeck_type';
    public static dynamic $X_CARD_NUM = 'x_card_num';
    public static dynamic $X_EXP_DATE = 'x_exp_date';
    public static dynamic $X_CARD_CODE = 'x_card_code';
    public static dynamic $X_TRANS_ID = 'x_trans_id';
    public static dynamic $X_AUTH_CODE = 'x_auth_code';
    public static dynamic $X_PO_NUM = 'x_po_num';
    public static dynamic $X_TAX = 'x_tax';
    public static dynamic $X_TAX_EXEMPT = 'x_tax_exempt';
    public static dynamic $X_FREIGHT = 'x_freight';
    public static dynamic $X_DUTY = 'x_duty';

    public static function jclinit(): void {
        if (self::$jci_AuthorizeNetData) {
            return;
        }
        self::$jci_AuthorizeNetData = true;
    }

    public function initFields_AuthorizeNetData(): this {
        return $this;
    }
    public function jinit_AuthorizeNetData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AuthorizeNetData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AuthorizeNetData(): void {
    \org\allbinary\business\user\commerce\money\payment\gateway\modules\processor\authorizenet\AuthorizeNetData::jclinit();
}

