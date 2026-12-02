// Generated Code Do Not Modify
namespace views\admin\workflow;

class AddValidationView extends \views\admin\workflow\WorkFlowView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public static bool $jci_AddValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_AddValidationView) {
            return;
        }
        self::$jci_AddValidationView = true;
    }

    public function initFields_AddValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_AddValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_WorkFlowView_1($transformInfoInterface);
        $this->initFields_AddValidationView();
        $this->workFlowInterface = \org\allbinary\logic\control\workflow\NewWorkFlowFactory::getInstance_0()->getInstance_3($this->abeClientInformation, $this->getPropertiesHashMap_0(), $this->getPageContext_0());
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            return true;
        } catch (\Throwable $jxN71886) {
            $jcN71886 = \JR::caught($jxN71886);
            if (($jcN71886 is \java\lang\Exception)) {
                $e = $jcN71886;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71886;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((\org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->get_2($this->workFlowInterface->getName_0(), $this->getTransformInfoInterface_0()->getStoreName_0()) !== null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('Workflow already exist', $this, 'validationInfo()');
                }
                $stringBuffer->append_1('The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72125) {
            $jcN72125 = \JR::caught($jxN72125);
            if (($jcN72125 is \java\lang\Exception)) {
                $e = $jcN72125;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN72125;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AddValidationView(): void {
    \views\admin\workflow\AddValidationView::jclinit();
}

