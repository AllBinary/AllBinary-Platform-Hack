// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\transform\info;

class BasicViewData extends \java\lang\Object_ {
    public dynamic $GENERICDIR = null;
    public dynamic $USERDIR = null;
    public dynamic $ADDRESSDIR = null;
    public dynamic $BILLINGADDRESSDIR = null;
    public dynamic $SHIPPINGADDRESSDIR = null;
    public dynamic $COMMERCEDIR = null;
    public dynamic $INVENTORYDIR = null;
    public dynamic $BASKETDIR = null;
    public dynamic $ITEMDIR = null;
    public dynamic $MONEYDIR = null;
    public dynamic $SHIPPINGDIR = null;
    public dynamic $ORDERDIR = null;
    public dynamic $ORDEREMAILDIR = null;
    public dynamic $ORDERHISTORYDIR = null;
    public dynamic $ORDERREVIEWDIR = null;
    public dynamic $PAYMENTDIR = null;
    public dynamic $GENERATIONDIR = null;
    public dynamic $PRODUCTSDIR = null;
    public dynamic $IGNOREXMLXSL = null;
    public dynamic $REVIEWORDERVIEWXSL = null;
    public dynamic $ORDERVIEWXSL = null;
    public dynamic $INVENTORYXSL = null;
    public dynamic $BASKETXSL = null;
    public dynamic $CHECKOUTBASKETXSL = null;
    public dynamic $MINIBASKETXSL = null;
    public dynamic $BILLINGADDRESSCHANGEFORMXSL = null;
    public dynamic $BILLINGADDRESSINPUTFORMXSL = null;
    public dynamic $BILLINGADDRESSVIEWXSL = null;
    public dynamic $SHIPPINGADDRESSCHANGEFORMXSL = null;
    public dynamic $SHIPPINGADDRESSINPUTFORMXSL = null;
    public dynamic $SHIPPINGADDRESSVIEWXSL = null;
    public dynamic $NEWTAXADDRESSXSL = null;
    public dynamic $EDITTAXADDRESSXSL = null;
    public dynamic $SHIPPINGMETHODSXSL = null;
    public dynamic $ORDERCUSTOMEREMAILVIEWXSL = null;
    public dynamic $ORDERMANAGEREMAILVIEWXSL = null;
    public dynamic $EDITCUSTOMERXSL = null;
    public dynamic $ORDERHISTORYXSL = null;
    public dynamic $PAYMENTVIEWXSL = null;
    public dynamic $SUMMARYXSL = null;
    public dynamic $PAYMENTGATEWAYOPTIONSXSL = null;
    public dynamic $MAKEPAYMENTVIEWXSL = null;
    public static bool $jci_BasicViewData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicViewData) {
            return;
        }
        self::$jci_BasicViewData = true;
        self::$instance = (new \org\allbinary\logic\visual\transform\info\BasicViewData())->jinit_BasicViewData_0();
    }

    public function initFields_BasicViewData(): this {
        $this->GENERICDIR = 'generic/';
        $this->USERDIR = (\JR::s($this->GENERICDIR) . 'user/');
        $this->ADDRESSDIR = (\JR::s($this->USERDIR) . 'address/');
        $this->BILLINGADDRESSDIR = (\JR::s($this->ADDRESSDIR) . 'billing/');
        $this->SHIPPINGADDRESSDIR = (\JR::s($this->ADDRESSDIR) . 'shipping/');
        $this->COMMERCEDIR = (\JR::s($this->USERDIR) . 'commerce/');
        $this->INVENTORYDIR = (\JR::s($this->COMMERCEDIR) . 'inventory/');
        $this->BASKETDIR = (\JR::s($this->INVENTORYDIR) . 'basket/');
        $this->ITEMDIR = (\JR::s($this->INVENTORYDIR) . 'item/');
        $this->MONEYDIR = (\JR::s($this->COMMERCEDIR) . 'money/');
        $this->SHIPPINGDIR = (\JR::s($this->COMMERCEDIR) . 'shipping/');
        $this->ORDERDIR = (\JR::s($this->INVENTORYDIR) . 'order/');
        $this->ORDEREMAILDIR = (\JR::s($this->ORDERDIR) . 'email/');
        $this->ORDERHISTORYDIR = (\JR::s($this->ORDERDIR) . 'history/');
        $this->ORDERREVIEWDIR = (\JR::s($this->ORDERDIR) . 'review/');
        $this->PAYMENTDIR = (\JR::s($this->MONEYDIR) . 'payment/');
        $this->GENERATIONDIR = (\JR::s($this->GENERICDIR) . 'generation/');
        $this->PRODUCTSDIR = (\JR::s($this->GENERICDIR) . 'products/');
        $this->IGNOREXMLXSL = (\JR::s($this->GENERICDIR) . 'ignoreXmlView.xsl');
        $this->REVIEWORDERVIEWXSL = (\JR::s($this->ORDERREVIEWDIR) . 'reviewOrderView.xsl');
        $this->ORDERVIEWXSL = $this->REVIEWORDERVIEWXSL;
        $this->INVENTORYXSL = (\JR::s($this->INVENTORYDIR) . 'inventory.xsl');
        $this->BASKETXSL = (\JR::s($this->BASKETDIR) . 'basket.xsl');
        $this->CHECKOUTBASKETXSL = (\JR::s($this->BASKETDIR) . 'staticBasket.xsl');
        $this->MINIBASKETXSL = (\JR::s($this->BASKETDIR) . 'miniBasket.xsl');
        $this->BILLINGADDRESSCHANGEFORMXSL = (\JR::s($this->BILLINGADDRESSDIR) . 'billingAddressChangeForm.xsl');
        $this->BILLINGADDRESSINPUTFORMXSL = (\JR::s($this->BILLINGADDRESSDIR) . 'billingAddressInputForm.xsl');
        $this->BILLINGADDRESSVIEWXSL = (\JR::s($this->BILLINGADDRESSDIR) . 'billingAddressView.xsl');
        $this->SHIPPINGADDRESSCHANGEFORMXSL = (\JR::s($this->SHIPPINGADDRESSDIR) . 'shippingAddressChangeForm.xsl');
        $this->SHIPPINGADDRESSINPUTFORMXSL = (\JR::s($this->SHIPPINGADDRESSDIR) . 'shippingAddressInputForm.xsl');
        $this->SHIPPINGADDRESSVIEWXSL = (\JR::s($this->SHIPPINGADDRESSDIR) . 'shippingAddressView.xsl');
        $this->NEWTAXADDRESSXSL = (\JR::s($this->SHIPPINGADDRESSDIR) . 'newTaxAddressView.xsl');
        $this->EDITTAXADDRESSXSL = (\JR::s($this->SHIPPINGADDRESSDIR) . 'editTaxAddressView.xsl');
        $this->SHIPPINGMETHODSXSL = (\JR::s($this->SHIPPINGDIR) . 'shippingMethods.xsl');
        $this->ORDERCUSTOMEREMAILVIEWXSL = (\JR::s($this->ORDEREMAILDIR) . 'orderCustomerEmailView.xsl');
        $this->ORDERMANAGEREMAILVIEWXSL = (\JR::s($this->ORDEREMAILDIR) . 'orderManagerEmailView.xsl');
        $this->EDITCUSTOMERXSL = (\JR::s($this->USERDIR) . 'editCustomerInputForm.xsl');
        $this->ORDERHISTORYXSL = (\JR::s($this->ORDERHISTORYDIR) . 'orderHistory.xsl');
        $this->PAYMENTVIEWXSL = (\JR::s($this->PAYMENTDIR) . 'paymentView.xsl');
        $this->SUMMARYXSL = (\JR::s($this->ITEMDIR) . 'summary/summary.xsl');
        $this->PAYMENTGATEWAYOPTIONSXSL = (\JR::s($this->PAYMENTDIR) . 'paymentGatewayOptions.xsl');
        $this->MAKEPAYMENTVIEWXSL = ((\JR::s($this->PAYMENTDIR) . 'invoice/') . 'makePayment.xsl');
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_BasicViewData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicViewData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicViewData(): void {
    \org\allbinary\logic\visual\transform\info\BasicViewData::jclinit();
}

