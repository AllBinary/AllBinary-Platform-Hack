// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\globals;

class EditGlobalsValidationView extends \views\business\context\modules\storefront\customizer\includes\globals\GlobalsView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_EditGlobalsValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditGlobalsValidationView) {
            return;
        }
        self::$jci_EditGlobalsValidationView = true;
    }

    public function initFields_EditGlobalsValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditGlobalsValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_GlobalsView_1($transformInfoInterface);
        $this->initFields_EditGlobalsValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $isValid = true;
            return $isValid;
        } catch (\Throwable $jxN71433) {
            $jcN71433 = \JR::caught($jxN71433);
            if (($jcN71433 is \java\lang\Exception)) {
                $e = $jcN71433;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71433;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71707) {
            $jcN71707 = \JR::caught($jxN71707);
            if (($jcN71707 is \java\lang\Exception)) {
                $e = $jcN71707;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71707;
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
function jclinit_EditGlobalsValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\globals\EditGlobalsValidationView::jclinit();
}

