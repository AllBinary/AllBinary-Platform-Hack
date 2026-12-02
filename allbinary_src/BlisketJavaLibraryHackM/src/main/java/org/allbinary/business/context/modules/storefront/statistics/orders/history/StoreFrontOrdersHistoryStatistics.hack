// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront\statistics\orders\history;

class StoreFrontOrdersHistoryStatistics extends \java\lang\Object_ implements \org\allbinary\business\context\modules\storefront\statistics\orders\history\StoreFrontOrdersHistoryStatisticsInterface {
    public dynamic $numberOfOrdersLong = null;
    public dynamic $subTotalMoney = null;
    public dynamic $shippingCostMoney = null;
    public dynamic $taxesMoney = null;
    public dynamic $totalMoney = null;
    public static bool $jci_StoreFrontOrdersHistoryStatistics = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontOrdersHistoryStatistics) {
            return;
        }
        self::$jci_StoreFrontOrdersHistoryStatistics = true;
    }

    public function initFields_StoreFrontOrdersHistoryStatistics(): this {
        return $this;
    }
    public function jinit_StoreFrontOrdersHistoryStatistics_1(dynamic $storeFrontInterface): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontOrdersHistoryStatistics();
        $this->subTotalMoney = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_0();
        $this->shippingCostMoney = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_0();
        $this->taxesMoney = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_0();
        $this->totalMoney = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_0();
        $orderHistoryEntityInterface = \org\allbinary\data\tables\user\commerce\inventory\order\OrderHistoryEntityFactory::getInstance_0();
        $orderHistoryInterfaceVector = $orderHistoryEntityInterface->getStoreOrders_1($storeFrontInterface);
        $numberOfOrders = 0;
        $orderHistoryInterface = \JR::nul();
        $size = $orderHistoryInterfaceVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $orderHistoryInterface = $orderHistoryInterfaceVector->get_1($index);
            $numberOfOrders = \JR::ladd($numberOfOrders, 1);
            $this->subTotalMoney->add_1($orderHistoryInterface->getSubTotal_0());
            $this->shippingCostMoney->add_1($orderHistoryInterface->getShippingCost_0());
            $this->taxesMoney->add_1($orderHistoryInterface->getTaxes_0());
            $this->totalMoney->add_1($orderHistoryInterface->getTotal_0());
        }
        $this->numberOfOrdersLong = \JR::box('Long', $numberOfOrders);
        return $this;
    }
    public function getNumberOfOrders_0(): dynamic {
        return $this->numberOfOrdersLong;
    }
    public function getSubTotal_0(): dynamic {
        return $this->subTotalMoney;
    }
    public function getShippingCost_0(): dynamic {
        return $this->shippingCostMoney;
    }
    public function getTaxes_0(): dynamic {
        return $this->taxesMoney;
    }
    public function getTotal_0(): dynamic {
        return $this->totalMoney;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $storeFrontOrdersHistoryStatisticsData = \org\allbinary\business\context\modules\storefront\statistics\orders\history\StoreFrontOrdersHistoryStatisticsData::getInstance_0();
        $hashMap->put_2($storeFrontOrdersHistoryStatisticsData->NUMBEROFORDERS, \JN::toString_0($this->getNumberOfOrders_0()));
        $hashMap->put_2($storeFrontOrdersHistoryStatisticsData->SUBTOTAL, $this->getSubTotal_0()->toString_0());
        $hashMap->put_2($storeFrontOrdersHistoryStatisticsData->SHIPPINGCOST, $this->getShippingCost_0()->toString_0());
        $hashMap->put_2($storeFrontOrdersHistoryStatisticsData->TAXES, $this->getTaxes_0()->toString_0());
        $hashMap->put_2($storeFrontOrdersHistoryStatisticsData->TOTAL, $this->getTotal_0()->toString_0());
        return $hashMap;
    }
    public function toVector_0(): dynamic {
        return null;
    }
    public function getKey_0(): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontOrdersHistoryStatistics(): void {
    \org\allbinary\business\context\modules\storefront\statistics\orders\history\StoreFrontOrdersHistoryStatistics::jclinit();
}

