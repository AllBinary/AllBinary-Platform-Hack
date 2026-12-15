// Generated Code Do Not Modify
namespace views\admin\workflow;

class WorkflowsValidationView extends \views\admin\workflow\WorkFlowsView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_WorkflowsValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_WorkflowsValidationView) {
            return;
        }
        self::$jci_WorkflowsValidationView = true;
    }

    public function initFields_WorkflowsValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_WorkflowsValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_WorkFlowsView_1($transformInfoInterface);
        $this->initFields_WorkflowsValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            return true;
        } catch (\Throwable $jxN71315) {
            $jcN71315 = \JR::caught($jxN71315);
            if (($jcN71315 is \java\lang\Exception)) {
                $e = $jcN71315;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71315;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Please Contact Administrator');
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71550) {
            $jcN71550 = \JR::caught($jxN71550);
            if (($jcN71550 is \java\lang\Exception)) {
                $e = $jcN71550;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71550;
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
function jclinit_WorkflowsValidationView(): void {
    \views\admin\workflow\WorkflowsValidationView::jclinit();
}

