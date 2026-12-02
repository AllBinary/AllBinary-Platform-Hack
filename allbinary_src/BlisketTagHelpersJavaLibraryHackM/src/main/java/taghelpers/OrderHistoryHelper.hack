// Generated Code Do Not Modify
namespace taghelpers;

class OrderHistoryHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $weblisketSession = null;
    public dynamic $storeFrontInterface = null;
    public dynamic $propertiesHashMap = null;
    public dynamic $pageContext = null;
    public dynamic $request = null;
    public dynamic $streetAddress = null;
    public dynamic $id = null;
    public dynamic $groupId = null;
    public dynamic $status = null;
    public dynamic $newStatus = null;
    public static bool $jci_OrderHistoryHelper = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryHelper) {
            return;
        }
        self::$jci_OrderHistoryHelper = true;
    }

    public function initFields_OrderHistoryHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderHistoryHelper_2(dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_OrderHistoryHelper();
        $this->propertiesHashMap = $propertiesHashMap;
        $this->pageContext = $pageContext;
        $this->request = $pageContext->getRequest_0();
        $storeName = $propertiesHashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        $this->newStatus = $propertiesHashMap->get_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS);
        if (($storeName !== null)) {
            $this->storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($storeName);
        }
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->id = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID);
        $this->groupId = $this->request->getParameter_1(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$GROUP);
        if (($this->newStatus === null)) {
            $this->newStatus = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS);
        }
    }
    public function setOrderStatus_0(): dynamic {
        try {
            $success = ('Status successfully set to: ' . \JR::s($this->status));
            $orderReviewInterface = \org\allbinary\business\user\commerce\inventory\order\OrderHistoryFactory::getInstance_1($this->id);
            $status = $orderReviewInterface->getStatus_0();
            if ((\JS::compareTo_1($status, \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$CANCELLED) == 0)) {
                return (('Order ' . \JR::s($this->id)) . ' Already Cancelled<br/>');
            } else if ((\JS::compareTo_1($status, \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPED) == 0)) {
                return (('Order ' . \JR::s($this->id)) . ' Already Shipped. You can\'t cancel a shipped order.<br/>');
            } else if ((\JS::compareTo_1($status, \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$PREPROCESSING) == 0)) {
                return (('Order ' . \JR::s($this->id)) . ' has been cancelled.<br/>');
            } else if ((\JS::compareTo_1($status, \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$PARTIALLYSHIPPED) == 0)) {
                return (('Order ' . \JR::s($this->id)) . ' Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>');
            } else if ((\JS::compareTo_1($status, \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$PROCESSING) == 0)) {
                $orderHistoryEntityInterface = \org\allbinary\data\tables\user\commerce\inventory\order\OrderHistoryEntityFactory::getInstance_0();
                $orderHistoryEntityInterface->setStatus_2($this->id, $this->newStatus);
                return (('Order ' . \JR::s($this->id)) . ' has been cancelled.<br/>');
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'setOrderStatus()');
            }
            return 'Error Setting Order Status';
        } catch (\Throwable $jxN74529) {
            $jcN74529 = \JR::caught($jxN74529);
            if (($jcN74529 is \java\lang\Exception)) {
                $e = $jcN74529;
            $error = 'Failed to set order status';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus()', $e);
            }
            return ((((\JR::s($error) . '<br/>') . 'Exception: ') . \JR::str($e)) . '<br/>');
            } else {
                throw $jxN74529;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryHelper(): void {
    \taghelpers\OrderHistoryHelper::jclinit();
}

