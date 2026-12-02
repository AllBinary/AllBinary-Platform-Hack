// Generated Code Do Not Modify
namespace views\admin\customizers;

class CustomizersValidationView extends \views\admin\customizers\CustomizersView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_CustomizersValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_CustomizersValidationView) {
            return;
        }
        self::$jci_CustomizersValidationView = true;
    }

    public function initFields_CustomizersValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CustomizersValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_CustomizersView_1($transformInfoInterface);
        $this->initFields_CustomizersValidationView();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (($this->customizersVector->size_0() > 0)) {
                return true;
            } else {
                return false;
            }
        } catch (\Throwable $jxN70098) {
            $jcN70098 = \JR::caught($jxN70098);
            if (($jcN70098 is \java\lang\Exception)) {
                $e = $jcN70098;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70098;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            return 'No Customizers';
        } catch (\Throwable $jxN70392) {
            $jcN70392 = \JR::caught($jxN70392);
            if (($jcN70392 is \java\lang\Exception)) {
                $e = $jcN70392;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70392;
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
function jclinit_CustomizersValidationView(): void {
    \views\admin\customizers\CustomizersValidationView::jclinit();
}

