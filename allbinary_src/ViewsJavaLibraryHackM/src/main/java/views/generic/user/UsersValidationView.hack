// Generated Code Do Not Modify
namespace views\generic\user;

class UsersValidationView extends \views\generic\user\UsersView implements \org\allbinary\logic\control\validate\ValidationComponentInterface {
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
        $this->userVector = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->getCustomers_0();
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            if (($this->userVector->size_0() > 0)) {
                return true;
            } else {
                return false;
            }
        } catch (\Throwable $jxN72097) {
            $jcN72097 = \JR::caught($jxN72097);
            if (($jcN72097 is \java\lang\Exception)) {
                $e = $jcN72097;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN72097;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            return 'No Users';
        } catch (\Throwable $jxN72398) {
            $jcN72398 = \JR::caught($jxN72398);
            if (($jcN72398 is \java\lang\Exception)) {
                $e = $jcN72398;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN72398;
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
    \views\generic\user\UsersValidationView::jclinit();
}

