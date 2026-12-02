// Generated Code Do Not Modify
namespace views\admin\user;

class UsersValidationView extends \views\admin\user\UsersView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
    public dynamic $logUtil = null;
    public static bool $jci_UsersValidationView = false;

    public static function jclinit(): void {
        if (self::$jci_UsersValidationView) {
            return;
        }
        self::$jci_UsersValidationView = true;
    }

    public function initFields_UsersValidationView(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UsersValidationView_1(dynamic $transformInfoInterface): this {
        $this->jinit_UsersView_1($transformInfoInterface);
        $this->initFields_UsersValidationView();
        $httpTransformInfoInterface = $this->getTransformInfoInterface_0();
        $role = $httpTransformInfoInterface->getPropertiesHashMap_0()->get_1(\JS::toString_0(\org\allbinary\business\user\role\UserRoleData::$NAME));
        $userRole = \org\allbinary\business\user\role\UserRoleB::getRole_1($role);
        $this->userVector = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getUsersWithRole_1($userRole);
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (($this->userVector->size_0() > 0)) {
                return true;
            } else {
                return false;
            }
        } catch (\Throwable $jxN71457) {
            $jcN71457 = \JR::caught($jxN71457);
            if (($jcN71457 is \java\lang\Exception)) {
                $e = $jcN71457;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN71457;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            return 'No Users';
        } catch (\Throwable $jxN71758) {
            $jcN71758 = \JR::caught($jxN71758);
            if (($jcN71758 is \java\lang\Exception)) {
                $e = $jcN71758;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71758;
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
function jclinit_UsersValidationView(): void {
    \views\admin\user\UsersValidationView::jclinit();
}

