// Generated Code Do Not Modify
namespace admin\taghelpers;

class UpdateOrderHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public dynamic $entryId = null;
    public dynamic $orderId = null;
    public dynamic $userName = null;
    public dynamic $storeName = null;
    public dynamic $shipDate = null;
    public dynamic $orderDate = null;
    public dynamic $transDate = null;
    public dynamic $cancelDate = null;
    public dynamic $status = null;
    public dynamic $paymentMethod = null;
    public dynamic $name = null;
    public dynamic $type = null;
    public dynamic $expiration = null;
    public dynamic $number = null;
    public dynamic $encryption = null;
    public dynamic $billingName = null;
    public dynamic $billingStreet = null;
    public dynamic $billingCity = null;
    public dynamic $billingState = null;
    public dynamic $billingCode = null;
    public dynamic $billingCountry = null;
    public dynamic $shippingName = null;
    public dynamic $shippingStreet = null;
    public dynamic $shippingCity = null;
    public dynamic $shippingState = null;
    public dynamic $shippingCode = null;
    public dynamic $shippingCountry = null;
    public dynamic $shippingMethodName = null;
    public dynamic $subTotal = null;
    public dynamic $shippingCost = null;
    public dynamic $tax = null;
    public dynamic $total = null;
    public dynamic $special = null;
    public dynamic $userComment = null;
    public dynamic $userCancelComment = null;
    public dynamic $storeComment = null;
    public dynamic $storeCancelComment = null;
    public static bool $jci_UpdateOrderHelper = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateOrderHelper) {
            return;
        }
        self::$jci_UpdateOrderHelper = true;
    }

    public function initFields_UpdateOrderHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UpdateOrderHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_UpdateOrderHelper();
        $this->request = $pageContext->getRequest_0();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->entryId = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ID);
        $this->orderId = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID);
        $this->userName = $this->request->getParameter_1(\org\allbinary\business\user\UserData::$USERNAME);
        $this->storeName = $this->request->getParameter_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        $this->shipDate = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPEDDATE);
        $this->orderDate = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$ORDERDATE);
        $this->transDate = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TRANSDATE);
        $this->cancelDate = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$CANCELDATE);
        $this->status = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS);
        $this->paymentMethod = $this->request->getParameter_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$METHOD);
        $this->name = $this->request->getParameter_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$NAME);
        $this->type = $this->request->getParameter_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$TYPE);
        $this->expiration = $this->request->getParameter_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$EXPIRATION);
        $this->number = $this->request->getParameter_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$NUMBER);
        $this->encryption = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ENCRYPTION);
        $this->billingName = $this->request->getParameter_1(\org\allbinary\business\user\address\BillingAddressData::$NAME);
        $this->billingStreet = $this->request->getParameter_1(\org\allbinary\business\user\address\BillingAddressData::$STREET);
        $this->billingCity = $this->request->getParameter_1(\org\allbinary\business\user\address\BillingAddressData::$CITY);
        $this->billingState = $this->request->getParameter_1(\org\allbinary\business\user\address\BillingAddressData::$STATE);
        $this->billingCode = $this->request->getParameter_1(\org\allbinary\business\user\address\BillingAddressData::$CODE);
        $this->billingCountry = $this->request->getParameter_1(\org\allbinary\business\user\address\BillingAddressData::$COUNTRY);
        $this->shippingName = $this->request->getParameter_1(\org\allbinary\business\user\address\ShippingAddressData::$NAME);
        $this->shippingStreet = $this->request->getParameter_1(\org\allbinary\business\user\address\ShippingAddressData::$STREET);
        $this->shippingCity = $this->request->getParameter_1(\org\allbinary\business\user\address\ShippingAddressData::$CITY);
        $this->shippingState = $this->request->getParameter_1(\org\allbinary\business\user\address\ShippingAddressData::$STATE);
        $this->shippingCode = $this->request->getParameter_1(\org\allbinary\business\user\address\ShippingAddressData::$CODE);
        $this->shippingCountry = $this->request->getParameter_1(\org\allbinary\business\user\address\ShippingAddressData::$COUNTRY);
        $this->shippingMethodName = $this->request->getParameter_1(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$NAME);
        $this->subTotal = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SUBTOTAL);
        $this->shippingCost = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPINGCOST);
        $this->tax = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TAX);
        $this->total = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TOTAL);
        $this->special = $this->request->getParameter_1(\org\allbinary\business\entry\EntryData::getInstance_0()->SPECIAL);
        $this->userComment = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$CUSTOMERCOMMENT);
        $this->userCancelComment = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$CUSTOMERCANCELCOMMENT);
        $this->storeComment = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$STORECOMMENT);
        $this->storeCancelComment = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$STORECANCELCOMMENT);
    }
    public function update_0(): dynamic {
        try {
            $success = 'Successful update';
            $orderHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $whereHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
            $orderHashMap->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->ID, $this->entryId);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID, $this->orderId);
            $orderHashMap->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
            $orderHashMap->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPEDDATE, $this->shipDate);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$ORDERDATE, $this->orderDate);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TRANSDATE, $this->transDate);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$CANCELDATE, $this->cancelDate);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS, $this->status);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\money\payment\PaymentData::$METHOD, $this->paymentMethod);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\money\payment\PaymentData::$NAME, $this->name);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\money\payment\PaymentData::$TYPE, $this->type);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\money\payment\PaymentData::$EXPIRATION, $this->expiration);
            $orderHashMap->put_2(\org\allbinary\business\user\address\BillingAddressData::$NAME, $this->billingName);
            $orderHashMap->put_2(\org\allbinary\business\user\address\BillingAddressData::$STREET, $this->billingStreet);
            $orderHashMap->put_2(\org\allbinary\business\user\address\BillingAddressData::$CITY, $this->billingCity);
            $orderHashMap->put_2(\org\allbinary\business\user\address\BillingAddressData::$STATE, $this->billingState);
            $orderHashMap->put_2(\org\allbinary\business\user\address\BillingAddressData::$CODE, $this->billingCode);
            $orderHashMap->put_2(\org\allbinary\business\user\address\BillingAddressData::$COUNTRY, $this->billingCountry);
            $orderHashMap->put_2(\org\allbinary\business\user\address\ShippingAddressData::$NAME, $this->shippingName);
            $orderHashMap->put_2(\org\allbinary\business\user\address\ShippingAddressData::$STREET, $this->shippingStreet);
            $orderHashMap->put_2(\org\allbinary\business\user\address\ShippingAddressData::$CITY, $this->shippingCity);
            $orderHashMap->put_2(\org\allbinary\business\user\address\ShippingAddressData::$STATE, $this->shippingState);
            $orderHashMap->put_2(\org\allbinary\business\user\address\ShippingAddressData::$CODE, $this->shippingCode);
            $orderHashMap->put_2(\org\allbinary\business\user\address\ShippingAddressData::$COUNTRY, $this->shippingCountry);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$NAME, $this->shippingMethodName);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SUBTOTAL, $this->subTotal);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPINGCOST, $this->shippingCost);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TAX, $this->tax);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TOTAL, $this->total);
            $orderHashMap->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->SPECIAL, $this->special);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderData::$CUSTOMERCOMMENT, $this->userComment);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderData::$CUSTOMERCANCELCOMMENT, $this->userCancelComment);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderData::$STORECOMMENT, $this->storeComment);
            $orderHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderData::$STORECANCELCOMMENT, $this->storeCancelComment);
            $whereHashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID, $this->orderId);
            \org\allbinary\data\tables\user\commerce\inventory\order\OrderHistoryEntityFactory::getInstance_0()->update_2($whereHashMap, $orderHashMap);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN74872) {
            $jcN74872 = \JR::caught($jxN74872);
            if (($jcN74872 is \java\lang\Exception)) {
                $e = $jcN74872;
            $error = 'Failed to update order table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN74872;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_UpdateOrderHelper(): void {
    \admin\taghelpers\UpdateOrderHelper::jclinit();
}

