// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\bodies\generic;

class InsertGenericBodyValidationView extends \views\business\context\modules\storefront\customizer\bodies\generic\GenericBodyCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_InsertGenericBodyValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_InsertGenericBodyValidationView) {
            return;
        }
        self::$jci_InsertGenericBodyValidationView = true;
    }

    public function initFields_InsertGenericBodyValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InsertGenericBodyValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_GenericBodyCustomizerView_1($transformInfoInterface);
        $this->initFields_InsertGenericBodyValidationView();
        $requestHashMap = (new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($this->getPageContext_0())->toHashMap_0();
        $this->body = (new \org\allbinary\logic\visual\transform\template\customizer\bodies\GenericBodyValidation())->jinit_GenericBodyValidation_1($requestHashMap);
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('Started Validation', $this, $this->commonStrings->IS_VALID);
            }
            $isValid = $this->body->isValid_0();
            if ((\JR::same($isValid, true))) {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this->body);
            }
            return $isValid;
        } catch (\Throwable $jxN70927) {
            $jcN70927 = \JR::caught($jxN70927);
            if (($jcN70927 is \java\lang\Exception)) {
                $e = $jcN70927;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70927;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->body->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71423) {
            $jcN71423 = \JR::caught($jxN71423);
            if (($jcN71423 is \java\lang\Exception)) {
                $e = $jcN71423;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71423;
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
        } catch (\Throwable $jxN71808) {
            $jcN71808 = \JR::caught($jxN71808);
            if (($jcN71808 is \java\lang\Exception)) {
                $e = $jcN71808;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'view()', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71808;
            }
        }
    }
    public function getTransformInfoInterface_0(): dynamic {
        return parent::getTransformInfoInterface_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_InsertGenericBodyValidationView(): void {
    \views\business\context\modules\storefront\customizer\bodies\generic\InsertGenericBodyValidationView::jclinit();
}

