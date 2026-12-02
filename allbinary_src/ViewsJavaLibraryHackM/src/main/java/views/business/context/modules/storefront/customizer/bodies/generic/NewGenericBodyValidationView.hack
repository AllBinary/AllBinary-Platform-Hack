// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\bodies\generic;

class NewGenericBodyValidationView extends \views\business\context\modules\storefront\customizer\bodies\generic\GenericBodyCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_NewGenericBodyValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_NewGenericBodyValidationView) {
            return;
        }
        self::$jci_NewGenericBodyValidationView = true;
    }

    public function initFields_NewGenericBodyValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_NewGenericBodyValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_GenericBodyCustomizerView_1($transformInfoInterface);
        $this->initFields_NewGenericBodyValidationView();
        $this->body = (new \org\allbinary\logic\visual\transform\template\customizer\bodies\GenericBodyValidation())->jinit_GenericBodyValidation_0();
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this->body);
            }
            return true;
        } catch (\Throwable $jxN70606) {
            $jcN70606 = \JR::caught($jxN70606);
            if (($jcN70606 is \java\lang\Exception)) {
                $e = $jcN70606;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70606;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->body->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70925) {
            $jcN70925 = \JR::caught($jxN70925);
            if (($jcN70925 is \java\lang\Exception)) {
                $e = $jcN70925;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70925;
            }
        }
    }
    public function toValidationInfoDoc_0(): dynamic {
        return null;
    }
    public function toValidationInfoNode_1(dynamic $document): dynamic {
        return null;
    }
    public function view_0(): dynamic {
        return \views\ValidationOnlyTempUtil::getInstance_0()->view_1($this);
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_NewGenericBodyValidationView(): void {
    \views\business\context\modules\storefront\customizer\bodies\generic\NewGenericBodyValidationView::jclinit();
}

