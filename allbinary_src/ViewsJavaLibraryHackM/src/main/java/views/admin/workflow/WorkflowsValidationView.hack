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
        } catch (\Throwable $jxN70141) {
            $jcN70141 = \JR::caught($jxN70141);
            if (($jcN70141 is \java\lang\Exception)) {
                $e = $jcN70141;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70141;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Please Contact Administrator');
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70376) {
            $jcN70376 = \JR::caught($jxN70376);
            if (($jcN70376 is \java\lang\Exception)) {
                $e = $jcN70376;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70376;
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

