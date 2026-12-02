// Generated Code Do Not Modify
namespace tags;

class StoreWorkFlowTag extends \tags\HelperTag {
    public dynamic $logUtil = null;
    public dynamic $viewName = null;
    public dynamic $viewFile = null;
    public static bool $jci_StoreWorkFlowTag = false;

    public static function jclinit(): void {
        if (self::$jci_StoreWorkFlowTag) {
            return;
        }
        self::$jci_StoreWorkFlowTag = true;
    }

    public function initFields_StoreWorkFlowTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_StoreWorkFlowTag_0(): this {
        $this->jinit_HelperTag_1((new \taghelpers\StoreTagWorkFlowHelperFactory())->jinit_StoreTagWorkFlowHelperFactory_0());
        $this->initFields_StoreWorkFlowTag();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function setName_1(dynamic $value): void {
        $this->viewName = $value;
        $this->getPropertiesHashMap_0()->put_2(\org\allbinary\logic\visual\transform\info\TransformInfoData::getInstance_0()->NAME, $this->viewName);
    }
    public function process_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->PROCESS);
            }
            $helperClass = \JR::getClass($this->getHelper_0());
            $method = $helperClass->getMethod_2($this->commonStrings->PROCESS, null);
            $result = $method->invoke_2($this->getHelper_0(), null);
            return \JN::intValue_0($result);
        } catch (\Throwable $jxN70108) {
            $jcN70108 = \JR::caught($jxN70108);
            if (($jcN70108 is \java\lang\Exception)) {
                $e = $jcN70108;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->PROCESS, $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN70108;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, $this->tagStrings->DO_START_TAG);
            }
            $this->setHelper_0();
            return $this->process_0();
        } catch (\Throwable $jxN70673) {
            $jcN70673 = \JR::caught($jxN70673);
            if (($jcN70673 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN70673;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN70673 is \java\lang\Exception)) {
                $e = $jcN70673;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN70673;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreWorkFlowTag(): void {
    \tags\StoreWorkFlowTag::jclinit();
}

