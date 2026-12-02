// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\meta;

class EditMetaValidationView extends \views\business\context\modules\storefront\customizer\includes\meta\MetaView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_EditMetaValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_EditMetaValidationView) {
            return;
        }
        self::$jci_EditMetaValidationView = true;
    }

    public function initFields_EditMetaValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditMetaValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_MetaView_1($transformInfoInterface);
        $this->initFields_EditMetaValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            $isValid = true;
            return $isValid;
        } catch (\Throwable $jxN70262) {
            $jcN70262 = \JR::caught($jxN70262);
            if (($jcN70262 is \java\lang\Exception)) {
                $e = $jcN70262;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70262;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70536) {
            $jcN70536 = \JR::caught($jxN70536);
            if (($jcN70536 is \java\lang\Exception)) {
                $e = $jcN70536;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70536;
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
function jclinit_EditMetaValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\meta\EditMetaValidationView::jclinit();
}

