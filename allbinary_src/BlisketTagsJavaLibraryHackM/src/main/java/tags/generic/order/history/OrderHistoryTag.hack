// Generated Code Do Not Modify
namespace tags\generic\order\history;

class OrderHistoryTag extends \tags\StoreValidationTransformTag {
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
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_OrderHistoryTag();
        return $this;
    }
    public function setStatus_1(dynamic $value): void {
        $this->status = $value;
    }
    public function setOrderStatus_0(): dynamic {
        try {
            $anyType = (new \taghelpers\OrderHistoryHelperFactory())->jinit_OrderHistoryHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('setOrderStatus', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70849) {
            $jcN70849 = \JR::caught($jxN70849);
            if (($jcN70849 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70849;
            throw \JR::t($e);
            } else if (($jcN70849 is \java\lang\Exception)) {
                $e = $jcN70849;
            $error = 'Failed to view order table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setOrderStatus()', $e);
            }
            return $error;
            } else {
                throw $jxN70849;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            $this->setName_1('Basic Order History View');
            $this->setObjectFile_1('views.generic.order.history.ValidationView');
            if (($this->getCommand_0() !== null)) {
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$SETSTATUS) == 0)) {
                    $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\user\commerce\inventory\order\OrderHistoryData::$STATUS, $this->status);
                    $this->pageContext->getOut_0()->print_1($this->setOrderStatus_0());
                } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$VIEW) == 0)) {
                } else {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('No Such View Command: ' . \JR::str($this->getCommand_0()))));
                }
                return parent::doStartTag_0();
            }
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Command Null'));
        } catch (\Throwable $jxN71388) {
            $jcN71388 = \JR::caught($jxN71388);
            if (($jcN71388 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71388;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71388 is \java\lang\Exception)) {
                $e = $jcN71388;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71388;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_OrderHistoryTag(): void {
    \tags\generic\order\history\OrderHistoryTag::jclinit();
}

