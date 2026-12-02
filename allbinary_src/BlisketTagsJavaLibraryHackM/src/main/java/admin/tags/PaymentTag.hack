// Generated Code Do Not Modify
namespace admin\tags;

class PaymentTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $storeName = null;
    public dynamic $propertiesHashMap = null;
    public static bool $jci_PaymentTag = false;

    public static function jclinit(): void {
        if (self::$jci_PaymentTag) {
            return;
        }
        self::$jci_PaymentTag = true;
    }

    public function initFields_PaymentTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PaymentTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_PaymentTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\PaymentHelperFactory())->jinit_PaymentHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\PaymentHelperFactory())->jinit_PaymentHelperFactory_0());
        return $this;
    }
    public function setStoreName_1(dynamic $value): void {
        $this->storeName = $value;
    }
    public function select_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\PaymentHelperFactory())->jinit_PaymentHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('select', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN71303) {
            $jcN71303 = \JR::caught($jxN71303);
            if (($jcN71303 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71303;
            throw \JR::t($e);
            } else if (($jcN71303 is \java\lang\Exception)) {
                $e = $jcN71303;
            $error = 'Failed to select Payment';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'selectPayment()', $e);
            }
            return $error;
            } else {
                throw $jxN71303;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
                $this->propertiesHashMap->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
                if (($this->getCommand_0() !== null)) {
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\commerce\money\payment\PaymentData::$SELECT) == 0)) {
                        $output = $this->select_0();
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGEXTRAOUTPUT)) {
                            $this->pageContext->getOut_0()->print_1((\JR::s($output) . '<br />'));
                        }
                        return $this->EVAL_BODY_INCLUDE;
                    } else {
                        return parent::doStartTag_0();
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71838) {
            $jcN71838 = \JR::caught($jxN71838);
            if (($jcN71838 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71838;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71838 is \java\lang\Exception)) {
                $e = $jcN71838;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71838;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaymentTag(): void {
    \admin\tags\PaymentTag::jclinit();
}

