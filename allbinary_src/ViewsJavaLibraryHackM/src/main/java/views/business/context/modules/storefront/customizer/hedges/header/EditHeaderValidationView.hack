// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\hedges\header;

class EditHeaderValidationView extends \views\business\context\modules\storefront\customizer\hedges\header\TopBarView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_EditHeaderValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditHeaderValidationView) {
            return;
        }
        self::$jci_EditHeaderValidationView = true;
    }

    public function initFields_EditHeaderValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditHeaderValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_TopBarView_1($transformInfoInterface);
        $this->initFields_EditHeaderValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $this->heading = (new \org\allbinary\logic\visual\transform\template\customizer\hedges\heading\HeadingValidation())->jinit_HeadingValidation_1(\views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->getViewDataForComponentsInObjectConfig_1($this->getTransformInfoInterface_0()));
            $isValid = $this->heading->isValid_0();
            return $isValid;
        } catch (\Throwable $jxN70632) {
            $jcN70632 = \JR::caught($jxN70632);
            if (($jcN70632 is \java\lang\Exception)) {
                $e = $jcN70632;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70632;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->heading->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70978) {
            $jcN70978 = \JR::caught($jxN70978);
            if (($jcN70978 is \java\lang\Exception)) {
                $e = $jcN70978;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70978;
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
function jclinit_EditHeaderValidationView(): void {
    \views\business\context\modules\storefront\customizer\hedges\header\EditHeaderValidationView::jclinit();
}

