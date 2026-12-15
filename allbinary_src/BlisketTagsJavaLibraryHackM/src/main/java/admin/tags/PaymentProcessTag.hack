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
        } catch (\Throwable $jxN70235) {
            $jcN70235 = \JR::caught($jxN70235);
            if (($jcN70235 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70235;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LICENSINGERROR)) {
                $this->logUtil->put_4('LicensingException', $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t($e);
            } else if (($jcN70235 is \java\lang\Exception)) {
                $e = $jcN70235;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70235;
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
        } catch (\Throwable $jxN70899) {
            $jcN70899 = \JR::caught($jxN70899);
            if (($jcN70899 is \java\lang\Exception)) {
                $e = $jcN70899;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN70899;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentProcessTag(): void {
    \admin\tags\PaymentProcessTag::jclinit();
}

