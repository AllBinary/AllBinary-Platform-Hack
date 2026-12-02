// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\includes\globals;

class NewGlobalsValidationView extends \views\business\context\modules\storefront\customizer\includes\globals\GlobalsView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_NewGlobalsValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_NewGlobalsValidationView) {
            return;
        }
        self::$jci_NewGlobalsValidationView = true;
    }

    public function initFields_NewGlobalsValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_NewGlobalsValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_GlobalsView_1($transformInfoInterface);
        $this->initFields_NewGlobalsValidationView();
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this);
            }
            return true;
        } catch (\Throwable $jxN70510) {
            $jcN70510 = \JR::caught($jxN70510);
            if (($jcN70510 is \java\lang\Exception)) {
                $e = $jcN70510;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70510;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70821) {
            $jcN70821 = \JR::caught($jxN70821);
            if (($jcN70821 is \java\lang\Exception)) {
                $e = $jcN70821;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70821;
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
function jclinit_NewGlobalsValidationView(): void {
    \views\business\context\modules\storefront\customizer\includes\globals\NewGlobalsValidationView::jclinit();
}

