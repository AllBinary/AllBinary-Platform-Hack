// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\style\css\template\retail;

class InsertCssValidationView extends \views\business\context\modules\storefront\customizer\includes\style\css\CssCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_InsertCssValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_InsertCssValidationView) {
            return;
        }
        self::$jci_InsertCssValidationView = true;
    }

    public function initFields_InsertCssValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InsertCssValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_CssCustomizerView_1($transformInfoInterface);
        $this->initFields_InsertCssValidationView();
        $requestHashMap = (new \org\allbinary\logic\communication\http\request\NameSpaceRequestParams())->jinit_NameSpaceRequestParams_1($this->getPageContext_0())->toHashMap_0();
        $this->styleValidationInterface = (new \org\allbinary\logic\visual\transform\template\customizer\includes\style\css\template\retail\CssStyleValidation())->jinit_CssStyleValidation_1($requestHashMap);
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            $isValid = true;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('Started Validation', $this, $this->commonStrings->IS_VALID);
            }
            if ((\JR::same($isValid, true))) {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this->styleValidationInterface);
            }
            return $isValid;
        } catch (\Throwable $jxN72257) {
            $jcN72257 = \JR::caught($jxN72257);
            if (($jcN72257 is \java\lang\Exception)) {
                $e = $jcN72257;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN72257;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72754) {
            $jcN72754 = \JR::caught($jxN72754);
            if (($jcN72754 is \java\lang\Exception)) {
                $e = $jcN72754;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN72754;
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
        try {
            return \views\business\context\modules\storefront\customizer\StoreCustomizerComponentUtil::getInstance_0()->generate_2($this->abeClientInformation, $this->getTransformInfoInterface_0());
        } catch (\Throwable $jxN73101) {
            $jcN73101 = \JR::caught($jxN73101);
            if (($jcN73101 is \java\lang\Exception)) {
                $e = $jcN73101;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN73101;
            }
        }
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_InsertCssValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\style\css\template\retail\InsertCssValidationView::jclinit();
}

