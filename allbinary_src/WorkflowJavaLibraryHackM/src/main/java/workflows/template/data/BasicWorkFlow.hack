// Generated Code Do Not Modify
namespace workflows\template\data;

class BasicWorkFlow extends \java\lang\Object_ implements \org\allbinary\logic\control\workflow\WorkFlowInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $abeClientInformation = null;
    public dynamic $validationDomNodeInterface = null;
    public dynamic $propertiesHashMap = null;
    public dynamic $pageContext = null;
    public static bool $jci_BasicWorkFlow = false;

    public static function jclinit(): void {
        if (self::$jci_BasicWorkFlow) {
            return;
        }
        self::$jci_BasicWorkFlow = true;
    }

    public function initFields_BasicWorkFlow(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_BasicWorkFlow_2(dynamic $propertiesHashMap, dynamic $pageContext): this {
        $this->jinit_Object_0();
        $this->initFields_BasicWorkFlow();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->WORKFLOW)) {
            $this->logUtil->putF_3(('Properties: ' . \JR::s($propertiesHashMap->toString_0())), $this, 'BasicWorkFlow()');
        }
        $this->propertiesHashMap = $propertiesHashMap;
        $this->pageContext = $pageContext;
        $this->validationDomNodeInterface = \org\allbinary\logic\visual\transform\TransformFactory::getInstance_0()->getInstance_3($this->abeClientInformation, $propertiesHashMap, $pageContext);
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->getPropertiesHashMap_0()->get_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME);
    }
    public function getPropertiesHashMap_0(): dynamic {
        return $this->propertiesHashMap;
    }
    public function getPageContext_0(): dynamic {
        return $this->pageContext;
    }
    public function process_0(): dynamic {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->WORKFLOW)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->PROCESS);
        }
        if (\JV::booleanValue_0($this->validationDomNodeInterface->isValid_0())) {
            $this->pageContext->getOut_0()->print_1($this->validationDomNodeInterface->view_0());
            return \java\lang\Integer::valueOf_1(\javax\servlet\jsp\tagext\TagSupport::$EVAL_BODY_INCLUDE);
        } else {
            $this->pageContext->getOut_0()->print_1($this->validationDomNodeInterface->validationInfo_0());
            return \java\lang\Integer::valueOf_1(\javax\servlet\jsp\tagext\TagSupport::$SKIP_BODY);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicWorkFlow(): void {
    \workflows\template\data\BasicWorkFlow::jclinit();
}

