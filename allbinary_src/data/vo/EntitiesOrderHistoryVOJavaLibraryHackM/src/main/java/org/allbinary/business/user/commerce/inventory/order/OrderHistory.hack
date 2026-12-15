// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\order;

class OrderHistory extends \org\allbinary\business\user\commerce\inventory\order\Order implements \org\allbinary\business\user\commerce\inventory\order\OrderHistoryInterface {
    public dynamic $userName = null;
    public dynamic $shippingAddress = null;
    public dynamic $billingAddress = null;
    public dynamic $payment = null;
    public dynamic $shipDate = null;
    public dynamic $orderDate = null;
    public dynamic $transDate = null;
    public dynamic $cancelDate = null;
    public dynamic $status = null;
    public dynamic $subTotal = null;
    public dynamic $shippingCost = null;
    public dynamic $taxes = null;
    public dynamic $total = null;
    public static bool $jci_OrderHistory = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHistory) {
            return;
        }
        self::$jci_OrderHistory = true;
    }

    public function initFields_OrderHistory(): this {
        return $this;
    }
    public function jinit_OrderHistory_1(dynamic $basketInterface): this {
        $this->jinit_Order_1($basketInterface);
        $this->initFields_OrderHistory();
        return $this;
    }
    public function jinit_OrderHistory_2_BasketInterface_OrderHistory(dynamic $basketInterface, dynamic $orderHistory): this {
        $this->jinit_Order_6($orderHistory->getStoreName_0(), $basketInterface, $orderHistory->getId_0(), $orderHistory->getShippingMethod_0(), $orderHistory->getSpecial_0(), $orderHistory->getPaymentMethod_0());
        $this->initFields_OrderHistory();
        $this->userName = $orderHistory->getUserName_0();
        $this->shippingAddress = $orderHistory->getShippingAddress_0();
        $this->billingAddress = $orderHistory->getBillingAddress_0();
        $this->payment = $orderHistory->getPaymentInfo_0();
        $this->shipDate = $orderHistory->getShipDate_0();
        $this->orderDate = $orderHistory->getOrderDate_0();
        $this->transDate = $orderHistory->getTransDate_0();
        $this->cancelDate = $orderHistory->getCancelDate_0();
        $this->status = $orderHistory->getStatus_0();
        $this->subTotal = $orderHistory->getSubTotal_0();
        $this->shippingCost = $orderHistory->getShippingCost_0();
        $this->taxes = $orderHistory->getTaxes_0();
        $this->total = $orderHistory->getTotal_0();
        parent::setUserComments_1($orderHistory->getUserComments_0());
        parent::setUserCancelComments_1($orderHistory->getUserCancelComments_0());
        parent::setStoreComments_1($orderHistory->getStoreComments_0());
        parent::setStoreCancelComments_1($orderHistory->getStoreCancelComments_0());
        return $this;
    }
    public function jinit_OrderHistory_2_BasketInterface_HashMap(dynamic $basketInterface, dynamic $orderHistoryHashMap): this {
        $this->jinit_Order_6($orderHistoryHashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME), $basketInterface, $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID), $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$NAME), $orderHistoryHashMap->get_1(\org\allbinary\business\entry\EntryData::getInstance_0()->SPECIAL), $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\money\payment\PaymentData::$METHOD));
        $this->initFields_OrderHistory();
        $this->shippingAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_6($orderHistoryHashMap->get_1(\org\allbinary\business\user\address\ShippingAddressData::$NAME), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\ShippingAddressData::$STREET), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\ShippingAddressData::$CITY), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\ShippingAddressData::$STATE), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\ShippingAddressData::$CODE), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\ShippingAddressData::$COUNTRY));
        $this->billingAddress = (new \org\allbinary\business\user\address\StreetAddress())->jinit_StreetAddress_6($orderHistoryHashMap->get_1(\org\allbinary\business\user\address\BillingAddressData::$NAME), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\BillingAddressData::$STREET), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\BillingAddressData::$CITY), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\BillingAddressData::$STATE), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\BillingAddressData::$CODE), $orderHistoryHashMap->get_1(\org\allbinary\business\user\address\BillingAddressData::$COUNTRY));
        $this->payment = (new \org\allbinary\business\user\commerce\money\payment\Payment())->jinit_Payment_1($orderHistoryHashMap);
        $this->userName = $orderHistoryHashMap->get_1(\org\allbinary\business\user\UserData::$USERNAME);
        $this->orderDate = $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$ORDERDATE);
        $this->shipDate = $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPEDDATE);
        $this->transDate = $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TRANSDATE);
        $this->cancelDate = $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$CANCELDATE);
        $this->status = $orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS);
        $this->subTotal = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SUBTOTAL));
        $this->total = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TOTAL));
        $this->shippingCost = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPINGCOST));
        $this->taxes = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TAX));
        parent::setUserComments_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$CUSTOMERCOMMENT));
        parent::setUserCancelComments_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$CUSTOMERCANCELCOMMENT));
        parent::setStoreComments_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$STORECOMMENT));
        parent::setStoreCancelComments_1($orderHistoryHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$STORECANCELCOMMENT));
        return $this;
    }
    public function setUserName_1(dynamic $value): void {
        $this->userName = $value;
    }
    public function setDefaultShippingAddress_1(dynamic $shippingAddress): void {
        $this->shippingAddress = $shippingAddress;
    }
    public function setBillingAddress_1(dynamic $billingAddress): void {
        $this->billingAddress = $billingAddress;
    }
    public function setPaymentInfo_1(dynamic $payment): void {
        $this->payment = $payment;
    }
    public function setShipDate_1(dynamic $value): void {
        $this->shipDate = $value;
    }
    public function setOrderDate_1(dynamic $value): void {
        $this->orderDate = $value;
    }
    public function setTransDate_1(dynamic $value): void {
        $this->transDate = $value;
    }
    public function setCancelDate_1(dynamic $value): void {
        $this->cancelDate = $value;
    }
    public function setStatus_1(dynamic $value): void {
        $this->status = $value;
    }
    public function setSubTotal_1(dynamic $value): void {
        $this->subTotal = $value;
    }
    public function setShippingCost_1(dynamic $value): void {
        $this->shippingCost = $value;
    }
    public function setTaxes_1(dynamic $value): void {
        $this->taxes = $value;
    }
    public function setTotal_1(dynamic $value): void {
        $this->total = $value;
    }
    public function getUserName_0(): dynamic {
        return $this->userName;
    }
    public function getShippingAddress_0(): dynamic {
        return $this->shippingAddress;
    }
    public function getBillingAddress_0(): dynamic {
        return $this->billingAddress;
    }
    public function getPaymentInfo_0(): dynamic {
        return $this->payment;
    }
    public function getShipDate_0(): dynamic {
        return $this->shipDate;
    }
    public function getOrderDate_0(): dynamic {
        return $this->orderDate;
    }
    public function getTransDate_0(): dynamic {
        return $this->transDate;
    }
    public function getCancelDate_0(): dynamic {
        return $this->cancelDate;
    }
    public function getStatus_0(): dynamic {
        return $this->status;
    }
    public function getSubTotal_0(): dynamic {
        return $this->subTotal;
    }
    public function getShippingCost_0(): dynamic {
        return $this->shippingCost;
    }
    public function getTaxes_0(): dynamic {
        return $this->taxes;
    }
    public function getTotal_0(): dynamic {
        return $this->total;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\business\user\UserData::$USERNAME, $this->userName);
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$ORDERDATE, $this->orderDate);
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPEDDATE, $this->shipDate);
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TRANSDATE, $this->transDate);
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$CANCELDATE, $this->cancelDate);
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$ORDERDATEFORMATTED, (new \java\util\Date())->jinit_Date_1(\JN::longValue_0(\JR::box('Long', $this->orderDate)))->toString_0());
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPEDDATEFORMATTED, (new \java\util\Date())->jinit_Date_1(\JN::longValue_0(\JR::box('Long', $this->shipDate)))->toString_0());
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TRANSDATEFORMATTED, (new \java\util\Date())->jinit_Date_1(\JN::longValue_0(\JR::box('Long', $this->transDate)))->toString_0());
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$CANCELDATEFORMATTED, (new \java\util\Date())->jinit_Date_1(\JN::longValue_0(\JR::box('Long', $this->cancelDate)))->toString_0());
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS, $this->status);
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SUBTOTAL, $this->subTotal->toString_0());
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TOTAL, $this->total->toString_0());
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPINGCOST, $this->shippingCost->toString_0());
        $hashMap->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$TAX, $this->taxes->toString_0());
        return $hashMap;
    }
    public function toXmlNode_1(dynamic $document): dynamic {
        $hashMap = $this->toHashMap_0();
        $keySet = $hashMap->keySet_0();
        $keyArray = $keySet->toArray_0();
        $size = \JR::alen($keyArray);
        $node = $document->createElement_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$ORDERHISTORY);
        $node->appendChild_1(parent::toXmlNode_1($document));
        $billingAddressNode = $document->createElement_1(\org\allbinary\business\user\address\BillingAddressData::$BILLINGADDRESS);
        $billingAddressNode->appendChild_1($this->billingAddress->toXmlNode_1($document));
        $shippingAddressNode = $document->createElement_1(\org\allbinary\business\user\address\ShippingAddressData::$SHIPPINGADDRESS);
        $shippingAddressNode->appendChild_1($this->shippingAddress->toXmlNode_1($document));
        $node->appendChild_1($billingAddressNode);
        $node->appendChild_1($shippingAddressNode);
        $node->appendChild_1($this->payment->toXmlNode_1($document));
        $i = 0;
        for (; ($i < $size); $i = \JR::i32($i + 1)) {
            $name = $keyArray->a[$i];
            $value = $hashMap->get_1($name);
            $value = \org\allbinary\logic\string\StringUtil::getInstance_0()->getNonNull_1($value);
            $node->appendChild_1(\org\allbinary\data\tree\dom\ModDomHelper::createNameValueNodes_3($document, $name, $value));
        }
        return $node;
    }
    public function getPaymentMethod_0(): dynamic {
        return parent::getPaymentMethod_0();
    }
    public function jinit_OrderHistory_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isA($a1, 'BasketInterface') || $a1 === null) && (\JR::isA($a2, 'OrderHistory') || $a2 === null)) {
            return $this->jinit_OrderHistory_2_BasketInterface_OrderHistory($a1, $a2);
        }
        if ((\JR::isA($a1, 'BasketInterface') || $a1 === null) && (\JR::isA($a2, 'HashMap') || $a2 === null)) {
            return $this->jinit_OrderHistory_2_BasketInterface_HashMap($a1, $a2);
        }
        return $this->jinit_OrderHistory_2_BasketInterface_OrderHistory($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistory(): void {
    \org\allbinary\business\user\commerce\inventory\order\OrderHistory::jclinit();
}

