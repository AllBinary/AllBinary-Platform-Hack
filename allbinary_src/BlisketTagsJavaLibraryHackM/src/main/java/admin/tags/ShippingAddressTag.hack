// Generated Code Do Not Modify
namespace admin\tags;

class ShippingAddressTag extends \admin\tags\TableTag {
    public dynamic $logUtil = null;
    public dynamic $value = null;
    public static bool $jci_ShippingAddressTag = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingAddressTag) {
            return;
        }
        self::$jci_ShippingAddressTag = true;
    }

    public function initFields_ShippingAddressTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ShippingAddressTag_0(): this {
        $this->jinit_TableTag_0();
        $this->initFields_ShippingAddressTag();
        $this->setTagHelperFactory_1((new \admin\taghelpers\ShippingAddressHelperFactory())->jinit_ShippingAddressHelperFactory_0());
        $this->setTagRequestHelperFactory_1((new \admin\taghelpers\ShippingAddressHelperFactory())->jinit_ShippingAddressHelperFactory_0());
        return $this;
    }
    public function setValue_1(dynamic $value): void {
        $this->value = $value;
    }
    public function set_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\ShippingAddressHelperFactory())->jinit_ShippingAddressHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('set', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70079) {
            $jcN70079 = \JR::caught($jxN70079);
            if (($jcN70079 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70079;
            throw \JR::t($e);
            } else if (($jcN70079 is \java\lang\Exception)) {
                $e = $jcN70079;
            $error = 'Failed to set Shipping Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'set()', $e);
            }
            return $error;
            } else {
                throw $jxN70079;
            }
        }
    }
    public function setToBillingAddress_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\ShippingAddressHelperFactory())->jinit_ShippingAddressHelperFactory_0()->getInstance_2($this->getPropertiesHashMap_0(), $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('setToBillingAddress', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70617) {
            $jcN70617 = \JR::caught($jxN70617);
            if (($jcN70617 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70617;
            throw \JR::t($e);
            } else if (($jcN70617 is \java\lang\Exception)) {
                $e = $jcN70617;
            $error = 'Failed Setting Shipping address to Billing Address';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setShippingAddressToBillingAddress()', $e);
            }
            return $error;
            } else {
                throw $jxN70617;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if ($this->isEnabled_0()) {
                if (($this->getCommand_0() !== null)) {
                    if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\ShippingAddressData::$SELECT) == 0)) {
                        $this->set_0();
                        return $this->EVAL_BODY_INCLUDE;
                    } else if ((\JV::compareTo_1($this->getCommand_0(), \org\allbinary\business\user\address\ShippingAddressData::$SETTOBILLINGADDRESS) == 0)) {
                        $this->setToBillingAddress_0();
                    } else {
                        return parent::doStartTag_0();
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71155) {
            $jcN71155 = \JR::caught($jxN71155);
            if (($jcN71155 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71155;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71155 is \java\lang\Exception)) {
                $e = $jcN71155;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71155;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingAddressTag(): void {
    \admin\tags\ShippingAddressTag::jclinit();
}

