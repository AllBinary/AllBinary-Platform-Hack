// Generated Code Do Not Modify
namespace admin\tags;

class PaymentProcessTag extends \tags\StoreValidationTransformTag {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentProcessTag = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentProcessTag) {
            return;
        }
        self::$jci_PaymentProcessTag = true;
    }

    public function initFields_PaymentProcessTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentProcessTag_0(): this {
        $this->jinit_StoreValidationTransformTag_0();
        $this->initFields_PaymentProcessTag();
        return $this;
    }
    public function process_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\PaymentProcessHelperFactory())->jinit_PaymentProcessHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2($this->commonStrings->PROCESS, null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70176) {
            $jcN70176 = \JR::caught($jxN70176);
            if (($jcN70176 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70176;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                $this->logUtil->put_4('LicensingException', $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t($e);
            } else if (($jcN70176 is \java\lang\Exception)) {
                $e = $jcN70176;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70176;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ((((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEORDEREVALBODYONERROR) == 0) || (\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEORDERANDEVALBODY) == 0)) || (\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                $this->pageContext->getOut_0()->print_1((\JR::str($this->process_0()) . '<br />'));
                if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEORDEREVALBODYONERROR) == 0)) {
                    return $this->SKIP_BODY;
                } else {
                    return $this->EVAL_BODY_INCLUDE;
                }
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Such Payment Processing Command'));
            }
        } catch (\Throwable $jxN70840) {
            $jcN70840 = \JR::caught($jxN70840);
            if (($jcN70840 is \java\lang\Exception)) {
                $e = $jcN70840;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN70840;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentProcessTag(): void {
    \admin\tags\PaymentProcessTag::jclinit();
}

