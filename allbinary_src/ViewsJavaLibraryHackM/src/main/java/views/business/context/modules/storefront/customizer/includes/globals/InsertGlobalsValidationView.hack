// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\globals;

class InsertGlobalsValidationView extends \views\business\context\modules\storefront\customizer\includes\globals\GlobalsView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_InsertGlobalsValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_InsertGlobalsValidationView) {
            return;
        }
        self::$jci_InsertGlobalsValidationView = true;
    }

    public function initFields_InsertGlobalsValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InsertGlobalsValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_GlobalsView_1($transformInfoInterface);
        $this->initFields_InsertGlobalsValidationView();
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            $isValid = true;
            \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this);
            return $isValid;
        } catch (\Throwable $jxN71633) {
            $jcN71633 = \JR::caught($jxN71633);
            if (($jcN71633 is \java\lang\Exception)) {
                $e = $jcN71633;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71633;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71964) {
            $jcN71964 = \JR::caught($jxN71964);
            if (($jcN71964 is \java\lang\Exception)) {
                $e = $jcN71964;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71964;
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
function jclinit_InsertGlobalsValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\globals\InsertGlobalsValidationView::jclinit();
}

