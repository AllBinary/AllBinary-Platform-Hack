// Generated Code Do Not Modify
namespace views\generic\user;

class NewUserView extends \views\generic\user\UserView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_NewUserView = false;

    public static function jclinit(): void {
        if (self::$jci_NewUserView) {
            return;
        }
        self::$jci_NewUserView = true;
    }

    public function initFields_NewUserView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_NewUserView_1(dynamic $transformInfoInterface): this {
        $this->jinit_UserView_1($transformInfoInterface);
        $this->initFields_NewUserView();
        $this->user = \org\allbinary\business\user\NewUserFactory::getInstance_0();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            return true;
        } catch (\Throwable $jxN70524) {
            $jcN70524 = \JR::caught($jxN70524);
            if (($jcN70524 is \java\lang\Exception)) {
                $e = $jcN70524;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70524;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1('Please Contact Administrator');
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN70759) {
            $jcN70759 = \JR::caught($jxN70759);
            if (($jcN70759 is \java\lang\Exception)) {
                $e = $jcN70759;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN70759;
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
function jclinit_NewUserView(): void {
    \views\generic\user\NewUserView::jclinit();
}

