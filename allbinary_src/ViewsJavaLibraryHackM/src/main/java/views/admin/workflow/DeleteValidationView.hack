// Generated Code Do Not Modify
namespace views\admin\workflow;

class DeleteValidationView extends \views\admin\workflow\WorkFlowView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $workFlowName = null;
    public static bool $jci_DeleteValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_DeleteValidationView) {
            return;
        }
        self::$jci_DeleteValidationView = true;
    }

    public function initFields_DeleteValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DeleteValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_WorkFlowView_1($transformInfoInterface);
        $this->initFields_DeleteValidationView();
        $this->workFlowName = $this->getPageContext_0()->getRequest_0()->getParameter_1(\org\allbinary\logic\control\workflow\WorkFlowData::getInstance_0()->NAME);
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('Name: ' . \JR::s($this->workFlowName)), $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (($this->workFlowName === null)) {
                return false;
            }
            if ((\org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->get_2($this->workFlowName, $this->getWeblisketSession_0()->getStoreName_0()) === null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('WorkFlow does not exist.', $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            return true;
        } catch (\Throwable $jxN72370) {
            $jcN72370 = \JR::caught($jxN72370);
            if (($jcN72370 is \java\lang\Exception)) {
                $e = $jcN72370;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN72370;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if (($this->workFlowName === null)) {
                $stringBuffer->append_1('WorkFlow name is invalid<br />');
            }
            if ((\org\allbinary\data\tables\workflow\WorkFlowEntityFactory::getInstance_0()->create2_0()->get_2($this->workFlowName, $this->getWeblisketSession_0()->getStoreName_0()) === null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('WorkFlow does not exist.', $this, 'validationInfo()');
                }
                $stringBuffer->append_1('WorkFlow does not exist<br />');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72873) {
            $jcN72873 = \JR::caught($jxN72873);
            if (($jcN72873 is \java\lang\Exception)) {
                $e = $jcN72873;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN72873;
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
function jclinit_DeleteValidationView(): void {
    \views\admin\workflow\DeleteValidationView::jclinit();
}

