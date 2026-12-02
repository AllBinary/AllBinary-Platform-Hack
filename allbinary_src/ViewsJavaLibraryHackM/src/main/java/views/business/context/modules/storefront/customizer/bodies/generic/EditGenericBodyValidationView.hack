// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\bodies\generic;

class EditGenericBodyValidationView extends \views\business\context\modules\storefront\customizer\bodies\generic\GenericBodyCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_EditGenericBodyValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditGenericBodyValidationView) {
            return;
        }
        self::$jci_EditGenericBodyValidationView = true;
    }

    public function initFields_EditGenericBodyValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditGenericBodyValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_GenericBodyCustomizerView_1($transformInfoInterface);
        $this->initFields_EditGenericBodyValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $document = \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->getViewDataForComponentsInObjectConfig_1($this->getTransformInfoInterface_0());
            $this->body = (new \org\allbinary\logic\visual\transform\template\customizer\bodies\GenericBodyValidation())->jinit_GenericBodyValidation_1($document);
            $isValid = $this->body->isValid_0();
            return $isValid;
        } catch (\Throwable $jxN70430) {
            $jcN70430 = \JR::caught($jxN70430);
            if (($jcN70430 is \java\lang\Exception)) {
                $e = $jcN70430;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70430;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->body->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70811) {
            $jcN70811 = \JR::caught($jxN70811);
            if (($jcN70811 is \java\lang\Exception)) {
                $e = $jcN70811;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70811;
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
function jclinit_EditGenericBodyValidationView(): void {
    \views\business\context\modules\storefront\customizer\bodies\generic\EditGenericBodyValidationView::jclinit();
}

