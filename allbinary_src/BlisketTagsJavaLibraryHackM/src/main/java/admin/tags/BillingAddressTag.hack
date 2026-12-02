// Generated Code Do Not Modify
namespace admin\tags;

class BillingAddressTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $value = null;
    public static bool $jci_BillingAddressTag = false;

    public static function jclinit(): void {
        if (self::$jci_BillingAddressTag) {
            return;
        }
        self::$jci_BillingAddressTag = true;
    }

    public function initFields_BillingAddressTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BillingAddressTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_BillingAddressTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\BillingAddressHelperFactory())->jinit_BillingAddressHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\BillingAddressHelperFactory())->jinit_BillingAddressHelperFactory_0());
        return $this;
    }
    public function setValue_1(dynamic $value): void {
        $this->value = $value;
    }
    public function set_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\BillingAddressHelperFactory())->jinit_BillingAddressHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('set', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70034) {
            $jcN70034 = \JR::caught($jxN70034);
            if (($jcN70034 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70034;
            throw \JR::t($e);
            } else if (($jcN70034 is \java\lang\Exception)) {
                $e = $jcN70034;
            $error = 'Failed to set billing Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'set()', $e);
            }
            return $error;
            } else {
                throw $jxN70034;
            }
        }
    }
    public function setToShippingAddress_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\BillingAddressHelperFactory())->jinit_BillingAddressHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('setToShippingAddress', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70572) {
            $jcN70572 = \JR::caught($jxN70572);
            if (($jcN70572 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70572;
            throw \JR::t($e);
            } else if (($jcN70572 is \java\lang\Exception)) {
                $e = $jcN70572;
            $error = 'Failed to Set Billing address to Shipping Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setToShippingAddress()', $e);
            }
            return $error;
            } else {
                throw $jxN70572;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                if (($this->getCommand_0() !== null)) {
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\BillingAddressData::$SELECT) == 0)) {
                        $this->set_0();
                        return $this->EVAL_BODY_INCLUDE;
                    } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\BillingAddressData::$SETTOSHIPPINGADDRESS) == 0)) {
                        $this->setToShippingAddress_0();
                    } else {
                        return parent::doStartTag_0();
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71110) {
            $jcN71110 = \JR::caught($jxN71110);
            if (($jcN71110 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71110;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71110 is \java\lang\Exception)) {
                $e = $jcN71110;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71110;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BillingAddressTag(): void {
    \admin\tags\BillingAddressTag::jclinit();
}

