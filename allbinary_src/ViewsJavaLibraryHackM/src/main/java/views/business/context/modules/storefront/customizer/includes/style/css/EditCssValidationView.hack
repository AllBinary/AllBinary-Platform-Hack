// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\style\css;

class EditCssValidationView extends \views\business\context\modules\storefront\customizer\includes\style\css\CssCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_EditCssValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditCssValidationView) {
            return;
        }
        self::$jci_EditCssValidationView = true;
    }

    public function initFields_EditCssValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditCssValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_CssCustomizerView_1($transformInfoInterface);
        $this->initFields_EditCssValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $document = \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->getViewDataForComponentsInObjectConfig_1($this->getTransformInfoInterface_0());
            $this->styleValidationInterface = (new \org\allbinary\logic\visual\transform\template\customizer\includes\style\css\GenericCssStyleValidation())->jinit_GenericCssStyleValidation_1($document);
            $isValid = $this->styleValidationInterface->isValid_0();
            return $isValid;
        } catch (\Throwable $jxN70429) {
            $jcN70429 = \JR::caught($jxN70429);
            if (($jcN70429 is \java\lang\Exception)) {
                $e = $jcN70429;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70429;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->styleValidationInterface->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70810) {
            $jcN70810 = \JR::caught($jxN70810);
            if (($jcN70810 is \java\lang\Exception)) {
                $e = $jcN70810;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70810;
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
function jclinit_EditCssValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\style\css\EditCssValidationView::jclinit();
}

