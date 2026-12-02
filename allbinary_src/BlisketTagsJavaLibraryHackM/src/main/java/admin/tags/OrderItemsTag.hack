// Generated Code Do Not Modify
namespace admin\tags;

class OrderItemsTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $status = null;
    public static bool $jci_OrderItemsTag = false;

    public static function jclinit(): void {
        if (self::$jci_OrderItemsTag) {
            return;
        }
        self::$jci_OrderItemsTag = true;
    }

    public function initFields_OrderItemsTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderItemsTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_OrderItemsTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\OrderItemsHelperFactory())->jinit_OrderItemsHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\OrderItemsRequestHelperFactory())->jinit_OrderItemsRequestHelperFactory_0());
        return $this;
    }
    public function setStatus_1(dynamic $value): void {
        $this->status = $value;
    }
    public function setOrderStatus_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\OrderItemsRequestHelperFactory())->jinit_OrderItemsRequestHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            if (($this->status === null)) {
                $helperClass = \JR::getClass($anyType);
                $method = $helperClass->getMethod_2('setOrderStatus', null);
                $result = $method->invoke_2($anyType, null);
                return $result;
            } else {
                $helperClass = \JR::getClass($anyType);
                $methodParams = \JR::arr(vec[\JR::getClass($this->status)]);
                $method = $helperClass->getMethod_2('setOrderStatus', $methodParams);
                $methodArgs = \JR::arr(vec[$this->status]);
                $result = $method->invoke_2($anyType, $methodArgs);
                return $result;
            }
        } catch (\Throwable $jxN70207) {
            $jcN70207 = \JR::caught($jxN70207);
            if (($jcN70207 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70207;
            throw \JR::t($e);
            } else if (($jcN70207 is \java\lang\Exception)) {
                $e = $jcN70207;
            $error = ('Failed to set Order status to: ' . \JR::s($this->status));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus()', $e);
            }
            return $error;
            } else {
                throw $jxN70207;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                if (($this->getCommand_0() !== null)) {
                    $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS, $this->status);
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SETSTATUS) == 0)) {
                        $this->pageContext->getOut_0()->print_1($this->setOrderStatus_0());
                    } else {
                        return parent::doStartTag_0();
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71093) {
            $jcN71093 = \JR::caught($jxN71093);
            if (($jcN71093 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71093;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71093 is \java\lang\Exception)) {
                $e = $jcN71093;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71093;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderItemsTag(): void {
    \admin\tags\OrderItemsTag::jclinit();
}

