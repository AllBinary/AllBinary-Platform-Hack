// Generated Code Do Not Modify
namespace admin\tags;

class ShippingTag extends \tags\CustomTagSupport {
    public dynamic $logUtil = null;
    public dynamic $command = null;
    public dynamic $storeName = null;
    public dynamic $propertiesHashMap = null;
    public static bool $jci_ShippingTag = false;

    public static function jclinit(): void {
        if (self::$jci_ShippingTag) {
            return;
        }
        self::$jci_ShippingTag = true;
    }

    public function initFields_ShippingTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ShippingTag_0(): this {
        $this->jinit_CustomTagSupport_0();
        $this->initFields_ShippingTag();
        return $this;
    }
    public function setCommand_1(dynamic $command): void {
        $this->command = $command;
    }
    public function setStoreName_1(dynamic $value): void {
        $this->storeName = $value;
    }
    public function setShippingType_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\ShippingHelperFactory())->jinit_ShippingHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('setShippingType', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN71210) {
            $jcN71210 = \JR::caught($jxN71210);
            if (($jcN71210 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71210;
            throw \JR::t($e);
            } else if (($jcN71210 is \java\lang\Exception)) {
                $e = $jcN71210;
            $error = 'Failed to view Shipping Type';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setShippingType()', $e);
            }
            return $error;
            } else {
                throw $jxN71210;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (($this->command !== null)) {
                $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
                $this->propertiesHashMap->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
                if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$SETSHIPPINGTYPE) == 0)) {
                    $this->setShippingType_0();
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71748) {
            $jcN71748 = \JR::caught($jxN71748);
            if (($jcN71748 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71748;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71748 is \java\lang\Exception)) {
                $e = $jcN71748;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71748;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ShippingTag(): void {
    \admin\tags\ShippingTag::jclinit();
}

