// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\meta;

class InsertMetaValidationView extends \views\business\context\modules\storefront\customizer\includes\meta\MetaView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_InsertMetaValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_InsertMetaValidationView) {
            return;
        }
        self::$jci_InsertMetaValidationView = true;
    }

    public function initFields_InsertMetaValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_InsertMetaValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_MetaView_1($transformInfoInterface);
        $this->initFields_InsertMetaValidationView();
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
        } catch (\Throwable $jxN71638) {
            $jcN71638 = \JR::caught($jxN71638);
            if (($jcN71638 is \java\lang\Exception)) {
                $e = $jcN71638;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71638;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71969) {
            $jcN71969 = \JR::caught($jxN71969);
            if (($jcN71969 is \java\lang\Exception)) {
                $e = $jcN71969;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71969;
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
function jclinit_InsertMetaValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\meta\InsertMetaValidationView::jclinit();
}

