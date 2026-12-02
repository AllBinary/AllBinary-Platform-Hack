// Generated Code Do Not Modify
namespace views\generic\user;

class AddValidationUserView extends \views\business\context\modules\storefront\HttpStoreComponentView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public dynamic $user = null;
    public static bool $jci_AddValidationUserView = false;

    public static function jclinit(): void {
        if (self::$jci_AddValidationUserView) {
            return;
        }
        self::$jci_AddValidationUserView = true;
    }

    public function initFields_AddValidationUserView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AddValidationUserView_1(dynamic $transformInfoInterface): this {
        $this->jinit_HttpStoreComponentView_1($transformInfoInterface);
        $this->initFields_AddValidationUserView();
        $this->user = \org\allbinary\business\user\NewUserFactory::getInstance_1($transformInfoInterface);
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if ((\org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getUser_1($this->user->getUserName_0()) !== null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('User already in existance.', $this, $this->commonStrings->IS_VALID);
                }
                return false;
            }
            if ((\JR::same($this->user->isValid_0(), false))) {
                return false;
            }
            return true;
        } catch (\Throwable $jxN71564) {
            $jcN71564 = \JR::caught($jxN71564);
            if (($jcN71564 is \java\lang\Exception)) {
                $e = $jcN71564;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71564;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            if ((\org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getUser_1($this->user->getUserName_0()) !== null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEW)) {
                    $this->logUtil->putF_3('User already exists', $this, 'validationInfo()');
                }
                $stringBuffer->append_1('The User Name you selected is already in use.<br/>  Please select another User Name.<br />');
            }
            if ((\JR::same($this->user->isValid_0(), false))) {
                $stringBuffer->append_1($this->user->validationInfo_0());
            }
            return $stringBuffer->toString_0();
        } catch (\Throwable $jxN72069) {
            $jcN72069 = \JR::caught($jxN72069);
            if (($jcN72069 is \java\lang\Exception)) {
                $e = $jcN72069;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN72069;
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
function jclinit_AddValidationUserView(): void {
    \views\generic\user\AddValidationUserView::jclinit();
}

