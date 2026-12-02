// Generated Code Do Not Modify
namespace admin\tags;

class StoreFrontTag extends \tags\CustomTagSupport {
    public dynamic $logUtil = null;
    public dynamic $command = null;
    public dynamic $storeName = null;
    public dynamic $propertiesHashMap = null;
    public static bool $jci_StoreFrontTag = false;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontTag) {
            return;
        }
        self::$jci_StoreFrontTag = true;
    }

    public function initFields_StoreFrontTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreFrontTag_0(): this {
        $this->jinit_CustomTagSupport_0();
        $this->initFields_StoreFrontTag();
        return $this;
    }
    public function setCommand_1(dynamic $command): void {
        $this->command = $command;
    }
    public function setStoreName_1(dynamic $value): void {
        $this->storeName = $value;
    }
    public function getCurrentLocation_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\StoreFrontHelperFactory())->jinit_StoreFrontHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('getCurrentLocation', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN70918) {
            $jcN70918 = \JR::caught($jxN70918);
            if (($jcN70918 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70918;
            throw \JR::t($e);
            } else if (($jcN70918 is \java\lang\Exception)) {
                $e = $jcN70918;
            $error = 'Failed to retrieve current location';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getCurrentLocation()', $e);
            }
            return $error;
            } else {
                throw $jxN70918;
            }
        }
    }
    public function getCurrentHomeLocation_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\StoreFrontHelperFactory())->jinit_StoreFrontHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $method = \JR::getClass($anyType)->getMethod_2('getCurrentHomeLocation', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN71421) {
            $jcN71421 = \JR::caught($jxN71421);
            if (($jcN71421 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71421;
            throw \JR::t($e);
            } else if (($jcN71421 is \java\lang\Exception)) {
                $e = $jcN71421;
            $error = 'Failed to retrieve current home location';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getCurrentHomeLocation()', $e);
            }
            return $error;
            } else {
                throw $jxN71421;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (($this->command !== null)) {
                $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
                $this->propertiesHashMap->put_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $this->storeName);
                if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$GETCURRENTLOCATION) == 0)) {
                    $this->pageContext->getOut_0()->print_1($this->getCurrentLocation_0());
                } else if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$GETCURRENTHOMELOCATION) == 0)) {
                    $this->pageContext->getOut_0()->print_1($this->getCurrentHomeLocation_0());
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71924) {
            $jcN71924 = \JR::caught($jxN71924);
            if (($jcN71924 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71924;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71924 is \java\lang\Exception)) {
                $e = $jcN71924;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71924;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontTag(): void {
    \admin\tags\StoreFrontTag::jclinit();
}

