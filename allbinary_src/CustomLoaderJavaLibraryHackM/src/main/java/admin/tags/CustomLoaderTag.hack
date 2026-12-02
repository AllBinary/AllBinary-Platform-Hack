// Generated Code Do Not Modify
namespace admin\tags;

class CustomLoaderTag extends \tags\CustomTagSupport {
    public dynamic $logUtil = null;
    public dynamic $command = null;
    public dynamic $webappPath = null;
    public dynamic $propertiesHashMap = null;
    public static bool $jci_CustomLoaderTag = false;

    public static function jclinit(): void {
        if (self::$jci_CustomLoaderTag) {
            return;
        }
        self::$jci_CustomLoaderTag = true;
    }

    public function initFields_CustomLoaderTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CustomLoaderTag_0(): this {
        $this->jinit_CustomTagSupport_0();
        $this->initFields_CustomLoaderTag();
        return $this;
    }
    public function setCommand_1(dynamic $command): void {
        $this->command = $command;
    }
    public function setWebappPath_1(dynamic $value): void {
        $this->webappPath = $value;
    }
    public function setCustomLoaderWebappPath_0(): void {
        try {
            $anyType = (new \admin\taghelpers\CustomLoaderHelperFactory())->jinit_CustomLoaderHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $methodParams = \JR::arr(vec[\JR::getClass($this->webappPath)]);
            $methodArgs = \JR::arr(vec[$this->webappPath]);
            $setMethod = $helperClass->getMethod_2('setWebappPath', $methodParams);
            $setMethod->invoke_2($anyType, $methodArgs);
        } catch (\Throwable $jxN70963) {
            $jcN70963 = \JR::caught($jxN70963);
            if (($jcN70963 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70963;
            throw \JR::t($e);
            } else if (($jcN70963 is \java\lang\Exception)) {
                $e = $jcN70963;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'setCustomLoaderWebappPath()', $e);
            }
            } else {
                throw $jxN70963;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, $this->tagStrings->DO_START_TAG);
            }
            if (($this->command !== null)) {
                $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
                if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$SET) == 0)) {
                    $this->setCustomLoaderWebappPath_0();
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN71521) {
            $jcN71521 = \JR::caught($jxN71521);
            if (($jcN71521 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN71521;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN71521 is \java\lang\Exception)) {
                $e = $jcN71521;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN71521;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomLoaderTag(): void {
    \admin\tags\CustomLoaderTag::jclinit();
}

