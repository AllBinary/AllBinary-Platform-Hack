// Generated Code Do Not Modify
namespace views\generic\user;

class DeleteValidationUserView extends \views\generic\user\UserView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $userName = null;
    public static bool $jci_DeleteValidationUserView = false;

    public static function jclinit(): void {
        if (self::$jci_DeleteValidationUserView) {
            return;
        }
        self::$jci_DeleteValidationUserView = true;
    }

    public function initFields_DeleteValidationUserView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_DeleteValidationUserView_1(dynamic $transformInfoInterface): this {
        $this->jinit_UserView_1($transformInfoInterface);
        $this->initFields_DeleteValidationUserView();
        $httpServletRequest = $this->getPageContext_0()->getRequest_0();
        $hashMap = (new \org\allbinary\logic\communication\http\request\RequestParams())->jinit_RequestParams_1($httpServletRequest)->toHashMap_0();
        $this->userName = (new \org\allbinary\business\user\username\UserName())->jinit_UserName_1($hashMap)->get_0();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
            $this->logUtil->putF_3(('User Name: ' . \JR::s($this->userName)), $this, $this->commonStrings->CONSTRUCTOR);
        }
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if ((\JR::same(\org\allbinary\business\user\username\UserName::getInstance_0()->isValid_1($this->userName), true))) {
                $this->user = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getUser_1($this->userName);
                if (($this->user === null)) {
                    return false;
                }
            } else {
                return false;
            }
            return true;
        } catch (\Throwable $jxN71876) {
            $jcN71876 = \JR::caught($jxN71876);
            if (($jcN71876 is \java\lang\Exception)) {
                $e = $jcN71876;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71876;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((\JR::same(\org\allbinary\business\user\username\UserName::getInstance_0()->isValid_1($this->userName), true))) {
                $this->user = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getUser_1($this->userName);
                if (($this->user === null)) {
                    $stringBuffer->append_1('User does not exist.<br />');
                }
            } else {
                $stringBuffer->append_1('User Name is not valid.<br />');
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72302) {
            $jcN72302 = \JR::caught($jxN72302);
            if (($jcN72302 is \java\lang\Exception)) {
                $e = $jcN72302;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN72302;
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
function jclinit_DeleteValidationUserView(): void {
    \views\generic\user\DeleteValidationUserView::jclinit();
}

