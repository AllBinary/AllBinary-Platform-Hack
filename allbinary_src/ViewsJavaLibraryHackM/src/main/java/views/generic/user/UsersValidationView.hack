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
        } catch (\Throwable $jxN70915) {
            $jcN70915 = \JR::caught($jxN70915);
            if (($jcN70915 is \java\lang\Exception)) {
                $e = $jcN70915;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to validate', $this, $this->commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN70915;
            }
        }
    }
    public function validationInfo_0(): dynamic {
        try {
            return 'No Users';
        } catch (\Throwable $jxN71216) {
            $jcN71216 = \JR::caught($jxN71216);
            if (($jcN71216 is \java\lang\Exception)) {
                $e = $jcN71216;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VIEWERROR)) {
                $this->logUtil->put_4('Failed to generate validation error info', $this, 'validationInfo()', $e);
            }
            return 'Error Getting Validation Info';
            } else {
                throw $jxN71216;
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

