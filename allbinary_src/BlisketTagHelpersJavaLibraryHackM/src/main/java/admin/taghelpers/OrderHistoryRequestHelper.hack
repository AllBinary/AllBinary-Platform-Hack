// Generated Code Do Not Modify
namespace admin\taghelpers;

class OrderHistoryRequestHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $request = null;
    public dynamic $id = null;
    public dynamic $groupId = null;
    public dynamic $status = null;
    public static bool $jci_OrderHistoryRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryRequestHelper) {
            return;
        }
        self::$jci_OrderHistoryRequestHelper = true;
    }

    public function initFields_OrderHistoryRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_OrderHistoryRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_OrderHistoryRequestHelper();
        $this->request = $pageContext->getRequest_0();
        $this->getFormData_0();
        return $this;
    }
    public function getFormData_0(): void {
        $this->id = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderData::$ID);
        $this->groupId = $this->request->getParameter_1(\org\allbinary\business\user\commerce\shipping\ShippingMethodData::$GROUP);
        $this->status = $this->request->getParameter_1(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS);
    }
    public function setOrderStatus_0(): dynamic {
        try {
            if ((\JS::compareTo_1($this->groupId, \org\allbinary\string\CommonPhoneStrings::getInstance_0()->ZERO) != 0)) {
                if (\org\allbinary\data\tables\user\commerce\inventory\order\OrderItemsEntityFactory::getInstance_0()->isEverythingShipped_1($this->id)) {
                    $this->status = \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SHIPPED;
                } else {
                    $this->status = \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$PARTIALLYSHIPPED;
                }
            }
            $success = ('Status successfully set to: ' . \JR::s($this->status));
            \org\allbinary\data\tables\user\commerce\inventory\order\OrderHistoryEntityFactory::getInstance_0()->setStatus_2($this->id, $this->status);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('Success', $this, 'setOrderStatus()');
            }
            return $success;
        } catch (\Throwable $jxN73751) {
            $jcN73751 = \JR::caught($jxN73751);
            if (($jcN73751 is \java\lang\Exception)) {
                $e = $jcN73751;
            $error = 'Failed to set order status';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus()', $e);
            }
            return $error;
            } else {
                throw $jxN73751;
            }
        }
    }
    public function setOrderStatus_1(dynamic $newStatus): dynamic {
        try {
            if (($newStatus === null)) {
                $newStatus = $this->status;
            }
            $success = ('Status successfully set to: ' . \JR::s($newStatus));
            \org\allbinary\data\tables\user\commerce\inventory\order\OrderHistoryEntityFactory::getInstance_0()->setStatus_2($this->id, $newStatus);
            $orderHistory = \org\allbinary\data\tables\user\commerce\inventory\order\OrderHistoryEntityFactory::getInstance_0()->getOrder_1($this->id);
            (new \org\allbinary\business\user\commerce\inventory\order\status\OrderStatusEmail())->jinit_OrderStatusEmail_2($this->abeClientInformation, $orderHistory)->process_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('Success', $this, 'setOrderStatus()');
            }
            return $success;
        } catch (\Throwable $jxN74398) {
            $jcN74398 = \JR::caught($jxN74398);
            if (($jcN74398 is \java\lang\Exception)) {
                $e = $jcN74398;
            $error = 'Failed to view order table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus(newStatus)', $e);
            }
            return $error;
            } else {
                throw $jxN74398;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryRequestHelper(): void {
    \admin\taghelpers\OrderHistoryRequestHelper::jclinit();
}

