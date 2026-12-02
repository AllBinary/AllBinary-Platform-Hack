// Generated Code Do Not Modify
namespace views\generic\user;

class EditValidationUserView extends \views\generic\user\UserView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $userName = null;
    public static bool $jci_EditValidationUserView = false;

    public static function jclinit(): void {
        if (self::$jci_EditValidationUserView) {
            return;
        }
        self::$jci_EditValidationUserView = true;
    }

    public function initFields_EditValidationUserView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EditValidationUserView_1(dynamic $transformInfoInterface): this {
        $this->jinit_UserView_1($transformInfoInterface);
        $this->initFields_EditValidationUserView();
        $this->userName = $this->getWeblisketSession_0()->getUserName_0();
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
            return $this->user->isValid_0();
        } catch (\Throwable $jxN71379) {
            $jcN71379 = \JR::caught($jxN71379);
            if (($jcN71379 is \java\lang\Exception)) {
                $e = $jcN71379;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71379;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if (\JV::booleanValue_0(\org\allbinary\business\user\username\UserName::getInstance_0()->isValid_1($this->userName))) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('User Name is valid', $this, 'validationInfo()');
                }
                $this->user = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getUser_1($this->userName);
                if (($this->user === null)) {
                    $stringBuffer->append_1('User does not exist.<br />');
                    return $stringBuffer->toString_0();
                }
            } else {
                $stringBuffer->append_1('User Name is not valid.<br />');
                return $stringBuffer->toString_0();
            }
            if ((\JR::same($this->user->isValid_0(), false))) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('User exists but is invalid - Probably manually modified', $this, 'validationInfo()');
                }
                $stringBuffer->append_1('User data is not valid - Please call administrator.<br />');
                $stringBuffer->append_1($this->user->validationInfo_0());
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN71815) {
            $jcN71815 = \JR::caught($jxN71815);
            if (($jcN71815 is \java\lang\Exception)) {
                $e = $jcN71815;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
            } else {
                throw $jxN71815;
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
function jclinit_EditValidationUserView(): void {
    \views\generic\user\EditValidationUserView::jclinit();
}

