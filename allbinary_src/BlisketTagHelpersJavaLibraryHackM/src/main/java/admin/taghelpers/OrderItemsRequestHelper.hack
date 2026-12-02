// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderItemsRequestHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $request = null;
    public dynamic $id = null;
    public dynamic $groupId = null;
    public dynamic $status = null;
    public static bool $jci_OrderItemsRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_OrderItemsRequestHelper) {
            return;
        }
        self::$jci_OrderItemsRequestHelper = true;
    }

    public function initFields_OrderItemsRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderItemsRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_OrderItemsRequestHelper();
        $this->request = $pageContext->getRequest_0();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->id = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID);
        $this->groupId = $this->request->getParameter_1(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$GROUP);
        $this->status = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS);
    }
    public function setOrderStatus_1(dynamic $newStatus): dynamic {
        try {
            if (($newStatus === null)) {
                $newStatus = $this->status;
            }
            $success = ('Status successfully set to: ' . \JR::s($newStatus));
            \org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntityFactory::getInstance_0()->setStatus_3($this->id, $this->groupId, $newStatus);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'setOrderStatus(newStatus)');
            }
            return $success;
        } catch (\Throwable $jxN69833) {
            $jcN69833 = \JR::caught($jxN69833);
            if (($jcN69833 is \java\lang\Exception)) {
                $e = $jcN69833;
            $error = 'Failed to view order table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus(newStatus)', $e);
            }
            return $error;
            } else {
                throw $jxN69833;
            }
        }
    }
    public function setOrderStatus_0(): dynamic {
        try {
            $success = ('Status successfully set to: ' . \JR::s($this->status));
            \org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntityFactory::getInstance_0()->setStatus_3($this->id, $this->groupId, $this->status);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'setOrderStatus(newStatus)');
            }
            return $success;
        } catch (\Throwable $jxN70359) {
            $jcN70359 = \JR::caught($jxN70359);
            if (($jcN70359 is \java\lang\Exception)) {
                $e = $jcN70359;
            $error = 'Failed to view order table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus(newStatus)', $e);
            }
            return $error;
            } else {
                throw $jxN70359;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderItemsRequestHelper(): void {
    \admin\taghelpers\OrderItemsRequestHelper::jclinit();
}

