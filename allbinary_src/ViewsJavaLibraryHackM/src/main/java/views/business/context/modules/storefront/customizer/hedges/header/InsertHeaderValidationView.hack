// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\hedges\header;

class InsertHeaderValidationView extends \views\business\context\modules\storefront\customizer\hedges\header\TopBarView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $LOGOPATH = null;
    public static bool $jci_InsertHeaderValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_InsertHeaderValidationView) {
            return;
        }
        self::$jci_InsertHeaderValidationView = true;
    }

    public function initFields_InsertHeaderValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->LOGOPATH = 'logo/';
        return $this;
    }
    public function jinit_InsertHeaderValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_TopBarView_1($transformInfoInterface);
        $this->initFields_InsertHeaderValidationView();
        $multipartRequestHashMap = (new \org\allbinary\logic\communication\http\request\MultipartRequestParams())->jinit_MultipartRequestParams_1($this->getPageContext_0())->toHashMap_0();
        $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($this->getWeblisketSession_0()->getStoreName_0());
        $fullPath = ((\JR::s(\org\allbinary\globals\URLGLOBALS::getWebappPath_0()) . \JR::s($storeFrontInterface->getCurrentHostNamePath_0())) . \JR::s($this->LOGOPATH));
        $multipartRequestHashMap->put_2(\org\allbinary\logic\visual\transform\template\customizer\widgets\logo\LogoData::getInstance_0()->IMAGEPATH, $fullPath);
        $this->heading = (new \org\allbinary\logic\visual\transform\template\customizer\hedges\heading\HeadingValidation())->jinit_HeadingValidation_1($multipartRequestHashMap);
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3('topbarValidation', $this, $this->commonStrings->IS_VALID);
            }
            $isValid = $this->heading->isValid_0();
            if ((\JR::same($isValid, true))) {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this);
            }
            return $isValid;
        } catch (\Throwable $jxN72719) {
            $jcN72719 = \JR::caught($jxN72719);
            if (($jcN72719 is \java\lang\Exception)) {
                $e = $jcN72719;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN72719;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->heading->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN73207) {
            $jcN73207 = \JR::caught($jxN73207);
            if (($jcN73207 is \java\lang\Exception)) {
                $e = $jcN73207;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN73207;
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
function jclinit_InsertHeaderValidationView(): void {
    \views\business\context\modules\storefront\customizer\hedges\header\InsertHeaderValidationView::jclinit();
}

