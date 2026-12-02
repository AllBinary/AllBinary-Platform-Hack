// Generated Code Do Not Modify
namespace admin\tags;

class PaymentGatewayTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public static bool $jci_PaymentGatewayTag = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentGatewayTag) {
            return;
        }
        self::$jci_PaymentGatewayTag = true;
    }

    public function initFields_PaymentGatewayTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentGatewayTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_PaymentGatewayTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\PaymentGatewayHelperFactory())->jinit_PaymentGatewayHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\PaymentGatewayHelperFactory())->jinit_PaymentGatewayHelperFactory_0());
        return $this;
    }
    public function process_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\PaymentGatewayHelperFactory())->jinit_PaymentGatewayHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2($this->commonStrings->PROCESS, null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70140) {
            $jcN70140 = \JR::caught($jxN70140);
            if (($jcN70140 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70140;
            $this->logUtil->put_4('LicensingException', $this, $this->commonStrings->PROCESS, $e);
            throw \JR::t($e);
            } else if (($jcN70140 is \java\lang\Exception)) {
                $e = $jcN70140;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70140;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                if ((((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEORDEREVALBODYONERROR) == 0) || (\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEORDERANDEVALBODY) == 0)) || (\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                    $output = $this->process_0();
                    {
                        $this->pageContext->getOut_0()->print_1((\JR::s($output) . '<br />'));
                    }
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\globals\GLOBALS2::$AUTHORIZEORDEREVALBODYONERROR) == 0)) {
                        return $this->SKIP_BODY;
                    } else {
                        return $this->EVAL_BODY_INCLUDE;
                    }
                } else {
                    return parent::doStartTag_0();
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN70742) {
            $jcN70742 = \JR::caught($jxN70742);
            if (($jcN70742 is \java\lang\Exception)) {
                $e = $jcN70742;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN70742;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentGatewayTag(): void {
    \admin\tags\PaymentGatewayTag::jclinit();
}

