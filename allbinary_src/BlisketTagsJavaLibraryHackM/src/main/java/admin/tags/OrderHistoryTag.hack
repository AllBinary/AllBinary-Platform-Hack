// Generated Code Do Not Modify
namespace admin\tags;

class OrderHistoryTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $status = null;
    public static bool $jci_OrderHistoryTag = false;

    public static function jclinit(): void {
        if (self::$jci_OrderHistoryTag) {
            return;
        }
        self::$jci_OrderHistoryTag = true;
    }

    public function initFields_OrderHistoryTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_OrderHistoryTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_OrderHistoryTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\OrderHistoryHelperFactory())->jinit_OrderHistoryHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\OrderHistoryRequestHelperFactory())->jinit_OrderHistoryRequestHelperFactory_0());
        return $this;
    }
    public function setStatus_1(dynamic $value): void {
        $this->status = $value;
    }
    public function setOrderStatus_0(): dynamic {
        try {
            $request = $this->pageContext->getRequest_0();
            $anyType = (new \admin\taghelpers\OrderHistoryRequestHelperFactory())->jinit_OrderHistoryRequestHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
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
        } catch (\Throwable $jxN70232) {
            $jcN70232 = \JR::caught($jxN70232);
            if (($jcN70232 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70232;
            throw \JR::t($e);
            } else if (($jcN70232 is \java\lang\Exception)) {
                $e = $jcN70232;
            $error = 'Failed to set Order Status';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus()', $e);
            }
            return $error;
            } else {
                throw $jxN70232;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                if (($this->getCommand_0() !== null)) {
                    $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS, $this->status);
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SETSTATUS) == 0)) {
                        $this->setOrderStatus_0();
                    } else {
                        return parent::doStartTag_0();
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71157) {
            $jcN71157 = \JR::caught($jxN71157);
            if (($jcN71157 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71157;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71157 is \java\lang\Exception)) {
                $e = $jcN71157;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71157;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryTag(): void {
    \admin\tags\OrderHistoryTag::jclinit();
}

