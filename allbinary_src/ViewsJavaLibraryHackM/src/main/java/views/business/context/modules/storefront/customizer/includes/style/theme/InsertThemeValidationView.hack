// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\style\theme;

class InsertThemeValidationView extends \views\business\context\modules\storefront\customizer\includes\style\theme\ThemeCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $requestHashMap = null;
    public static bool $jci_InsertThemeValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_InsertThemeValidationView) {
            return;
        }
        self::$jci_InsertThemeValidationView = true;
    }

    public function initFields_InsertThemeValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InsertThemeValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_ThemeCustomizerView_1($transformInfoInterface);
        $this->initFields_InsertThemeValidationView();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, 'started');
        }
        $this->requestHashMap = (new \org\allbinary\logic\communication\http\request\NameSpaceRequestParams())->jinit_NameSpaceRequestParams_1($this->getPageContext_0())->toHashMap_0();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, 'begin loading theme');
        }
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
            $themeValidation = (new \org\allbinary\logic\visual\theme\ThemeValidation())->jinit_ThemeValidation_2($this->getTransformInfoInterface_0(), $this->requestHashMap);
            if ((\JR::same($themeValidation->isValid_0(), false))) {
                $isValid = false;
            }
            $this->validationInterface = $themeValidation->getCssStyleValidation_0();
            $isValid = $this->validationInterface->isValid_0();
            if ((\JR::same($isValid, true))) {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this->validationInterface);
            }
            return $isValid;
        } catch (\Throwable $jxN71379) {
            $jcN71379 = \JR::caught($jxN71379);
            if (($jcN71379 is \java\lang\Exception)) {
                $e = $jcN71379;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71379;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72089) {
            $jcN72089 = \JR::caught($jxN72089);
            if (($jcN72089 is \java\lang\Exception)) {
                $e = $jcN72089;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN72089;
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
        } catch (\Throwable $jxN72436) {
            $jcN72436 = \JR::caught($jxN72436);
            if (($jcN72436 is \java\lang\Exception)) {
                $e = $jcN72436;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN72436;
            }
        }
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_InsertThemeValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\style\theme\InsertThemeValidationView::jclinit();
}

