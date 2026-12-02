// Generated Code Do Not Modify
namespace views\business\context\modules\storefront\customizer\bodies\generic\title;

class NewTitleBodyValidationView extends \views\business\context\modules\storefront\customizer\bodies\generic\title\TitleBodyCustomizerView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_NewTitleBodyValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_NewTitleBodyValidationView) {
            return;
        }
        self::$jci_NewTitleBodyValidationView = true;
    }

    public function initFields_NewTitleBodyValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_NewTitleBodyValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_TitleBodyCustomizerView_1($transformInfoInterface);
        $this->initFields_NewTitleBodyValidationView();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('View Name: ' . \JR::s($transformInfoInterface->getName_0())), $this, 'NewTitleBodyValidationView()');
        }
        $this->titleBody = (new \org\allbinary\logic\visual\transform\template\customizer\bodies\title\TitleBodyValidation())->jinit_TitleBodyValidation_0();
        return $this;
    }
    public function toXmlDoc_0(): dynamic {
        return null;
    }
    public function isValid_0(): dynamic {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                $this->logUtil->putF_3(('View Name: ' . \JR::s($this->getTransformInfoInterface_0()->getName_0())), $this, $this->commonStrings->IS_VALID);
            }
            {
                \views\business\context\modules\storefront\customizer\CustomizerUtil::getInstance_0()->insert_2($this->getTransformInfoInterface_0(), $this->titleBody);
            }
            return true;
        } catch (\Throwable $jxN70848) {
            $jcN70848 = \JR::caught($jxN70848);
            if (($jcN70848 is \java\lang\Exception)) {
                $e = $jcN70848;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70848;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1($this->titleBody->validationInfo_0());
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71305) {
            $jcN71305 = \JR::caught($jxN71305);
            if (($jcN71305 is \java\lang\Exception)) {
                $e = $jcN71305;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71305;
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
function jclinit_NewTitleBodyValidationView(): void {
    \views\business\context\modules\storefront\customizer\bodies\generic\title\NewTitleBodyValidationView::jclinit();
}

