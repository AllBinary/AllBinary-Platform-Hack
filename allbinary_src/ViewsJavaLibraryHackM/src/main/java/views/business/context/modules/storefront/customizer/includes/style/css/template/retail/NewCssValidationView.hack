// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\style\css\template\retail;

class NewCssValidationView extends \views\business\context\modules\storefront\customizer\includes\style\css\CssCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_NewCssValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_NewCssValidationView) {
            return;
        }
        self::$jci_NewCssValidationView = true;
    }

    public function initFields_NewCssValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_NewCssValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_CssCustomizerView_1($transformInfoInterface);
        $this->initFields_NewCssValidationView();
        $this->styleValidationInterface = (new \org\allbinary\logic\visual\transform\template\customizer\includes\style\css\template\retail\CssStyleValidation())->jinit_CssStyleValidation_0();
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this->styleValidationInterface);
            }
            return true;
        } catch (\Throwable $jxN71857) {
            $jcN71857 = \JR::caught($jxN71857);
            if (($jcN71857 is \java\lang\Exception)) {
                $e = $jcN71857;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71857;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->styleValidationInterface->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72176) {
            $jcN72176 = \JR::caught($jxN72176);
            if (($jcN72176 is \java\lang\Exception)) {
                $e = $jcN72176;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN72176;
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
function jclinit_NewCssValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\style\css\template\retail\NewCssValidationView::jclinit();
}

