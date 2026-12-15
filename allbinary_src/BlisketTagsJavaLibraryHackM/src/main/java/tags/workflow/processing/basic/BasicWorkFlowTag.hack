// Generated Code Do Not Modify
namespace tags\workflow\processing\basic;

class BasicWorkFlowTag extends \tags\StoreWorkFlowTag {
    public dynamic $logUtil = null;
    public static bool $jci_BasicWorkFlowTag = false;

    public static function jclinit(): void {
        if (self::$jci_BasicWorkFlowTag) {
            return;
        }
        self::$jci_BasicWorkFlowTag = true;
    }

    public function initFields_BasicWorkFlowTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicWorkFlowTag_0(): this {
        $this->jinit_StoreWorkFlowTag_0();
        $this->initFields_BasicWorkFlowTag();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function doStartTag_0(): int {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $this->logUtil->putF_3($this->commonStrings->START, $this, $this->tagStrings->DO_START_TAG);
            }
            $this->getPropertiesHashMap_0()->put_2(\org\allbinary\business\DynamicObjectData::$NAME, 'workflows.template.data.BasicStoreWorkFlow');
            return parent::doStartTag_0();
        } catch (\Throwable $jxN68737) {
            $jcN68737 = \JR::caught($jxN68737);
            if (($jcN68737 is \java\lang\Exception)) {
                $e = $jcN68737;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN68737;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicWorkFlowTag(): void {
    \tags\workflow\processing\basic\BasicWorkFlowTag::jclinit();
}

