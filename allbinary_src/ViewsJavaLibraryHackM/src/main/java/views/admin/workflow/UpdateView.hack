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
        } catch (\Throwable $jxN71336) {
            $jcN71336 = \JR::caught($jxN71336);
            if (($jcN71336 is \java\lang\Exception)) {
                $e = $jcN71336;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71336;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71575) {
            $jcN71575 = \JR::caught($jxN71575);
            if (($jcN71575 is \java\lang\Exception)) {
                $e = $jcN71575;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71575;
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

