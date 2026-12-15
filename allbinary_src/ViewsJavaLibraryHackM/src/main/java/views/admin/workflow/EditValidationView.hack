// Generated Code Do Not Modify
namespace views\admin\workflow;

class EditValidationView extends \views\admin\workflow\WorkFlowView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $workFlowName = null;
    public static bool $jci_EditValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditValidationView) {
            return;
        }
        self::$jci_EditValidationView = true;
    }

    public function initFields_EditValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_WorkFlowView_1($transformInfoInterface);
        $this->initFields_EditValidationView();
        $httpTransformInfoInterface = $this->getTransformInfoInterface_0();
        $this->workFlowName = $httpTransformInfoInterface->getPageContext_0()->getRequest_0()->getParameter_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME);
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (($this->workFlowName === null)) {
                return false;
            }
            if ((\org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->get_2($this->workFlowName, $this->getTransformInfoInterface_0()->getStoreName_0()) === null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('WorkFlow does not exist.', $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            return true;
        } catch (\Throwable $jxN73151) {
            $jcN73151 = \JR::caught($jxN73151);
            if (($jcN73151 is \java\lang\Exception)) {
                $e = $jcN73151;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN73151;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if (($this->workFlowName === null)) {
                $stringBuffer->append_1('WorkFlow name is invalid<br />');
            }
            if ((\org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->get_2($this->workFlowName, $this->getTransformInfoInterface_0()->getStoreName_0()) === null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('WorkFlow does not exist.', $this, 'validationInfo()');
                }
                $stringBuffer->append_1('WorkFlow does not exist<br />');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN73654) {
            $jcN73654 = \JR::caught($jxN73654);
            if (($jcN73654 is \java\lang\Exception)) {
                $e = $jcN73654;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN73654;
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
function jclinit_EditValidationView(): void {
    \views\admin\workflow\EditValidationView::jclinit();
}

