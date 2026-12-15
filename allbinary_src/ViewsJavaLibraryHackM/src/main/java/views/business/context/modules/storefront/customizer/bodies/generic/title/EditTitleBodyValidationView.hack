// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\bodies\generic\title;

class EditTitleBodyValidationView extends \views\business\context\modules\storefront\customizer\bodies\generic\title\TitleBodyCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_EditTitleBodyValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditTitleBodyValidationView) {
            return;
        }
        self::$jci_EditTitleBodyValidationView = true;
    }

    public function initFields_EditTitleBodyValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditTitleBodyValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_TitleBodyCustomizerView_1($transformInfoInterface);
        $this->initFields_EditTitleBodyValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $document = \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->getViewDataForComponentsInObjectConfig_1($this->getTransformInfoInterface_0());
            $this->titleBody = (new \org\allbinary\logic\visual\transform\template\customizer\bodies\title\TitleBodyValidation())->jinit_TitleBodyValidation_1($document);
            $isValid = $this->titleBody->isValid_0();
            return $isValid;
        } catch (\Throwable $jxN71731) {
            $jcN71731 = \JR::caught($jxN71731);
            if (($jcN71731 is \java\lang\Exception)) {
                $e = $jcN71731;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71731;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->titleBody->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72112) {
            $jcN72112 = \JR::caught($jxN72112);
            if (($jcN72112 is \java\lang\Exception)) {
                $e = $jcN72112;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN72112;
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
function jclinit_EditTitleBodyValidationView(): void {
    \views\business\context\modules\storefront\customizer\bodies\generic\title\EditTitleBodyValidationView::jclinit();
}

