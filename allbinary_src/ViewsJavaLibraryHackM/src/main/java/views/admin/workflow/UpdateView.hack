// Generated Code Do Not Modify
namespace views\admin\workflow;

class UpdateView extends \views\admin\workflow\WorkFlowView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_UpdateView = false;

    public static function jclinit(): void {
        if (self::$jci_UpdateView) {
            return;
        }
        self::$jci_UpdateView = true;
    }

    public function initFields_UpdateView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UpdateView_1(dynamic $transformInfoInterface): this {
        $this->jinit_WorkFlowView_1($transformInfoInterface);
        $this->initFields_UpdateView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            return true;
        } catch (\Throwable $jxN70161) {
            $jcN70161 = \JR::caught($jxN70161);
            if (($jcN70161 is \java\lang\Exception)) {
                $e = $jcN70161;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70161;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70400) {
            $jcN70400 = \JR::caught($jxN70400);
            if (($jcN70400 is \java\lang\Exception)) {
                $e = $jcN70400;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70400;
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
function jclinit_UpdateView(): void {
    \views\admin\workflow\UpdateView::jclinit();
}

