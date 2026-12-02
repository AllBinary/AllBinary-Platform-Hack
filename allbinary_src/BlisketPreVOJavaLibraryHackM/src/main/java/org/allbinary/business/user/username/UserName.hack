// Generated Code Do Not Modify
namespace org\allbinary\business\user\username;

class UserName extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $userName = null;
    public static bool $jci_UserName = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_UserName) {
            return;
        }
        self::$jci_UserName = true;
        self::$instance = (new \org\allbinary\business\user\username\UserName())->jinit_UserName_0();
    }

    public function initFields_UserName(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_UserName_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserName();
        return $this;
    }
    public function jinit_UserName_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_UserName();
        $this->userName = $hashMap->get_1(\org\allbinary\business\user\UserData::$USERNAME);
        return $this;
    }
    public function isValid_0(): dynamic {
        try {
            return $this->isValid_1($this->userName);
        } catch (\Throwable $jxN69094) {
            $jcN69094 = \JR::caught($jxN69094);
            if (($jcN69094 is \java\lang\Exception)) {
                $e = $jcN69094;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, 'isUserNameValid()', $e);
            }
            return false;
            } else {
                throw $jxN69094;
            }
        }
    }
    public function get_0(): dynamic {
        return $this->userName;
    }
    public function isValid_1(dynamic $aUserName): dynamic {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        try {
            $booleanFactory = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0();
            $valid = $booleanFactory->TRUE;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VALIDATION)) {
                $this->logUtil->putF_3(('UserName: ' . \JR::s($aUserName)), $this, $commonStrings->IS_VALID);
            }
            if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidRequired_3($aUserName, 5, \org\allbinary\business\user\UserData::$MAXLEN))) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->VALIDATION)) {
                    $this->logUtil->putF_3('UserName is invalid', $this, $commonStrings->IS_VALID);
                }
                $valid = $booleanFactory->FALSE;
            }
            return $valid;
        } catch (\Throwable $jxN69423) {
            $jcN69423 = \JR::caught($jxN69423);
            if (($jcN69423 is \java\lang\Exception)) {
                $e = $jcN69423;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4('Failed to validate form', $this, $commonStrings->IS_VALID, $e);
            }
            return false;
            } else {
                throw $jxN69423;
            }
        }
    }
    public static function getValidationInfo_1(dynamic $aUserName): dynamic {
        if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isValidRequired_3($aUserName, 5, \org\allbinary\business\user\UserData::$MAXLEN))) {
            return 'Please enter a User Name with more than 5 characters.<br/>';
        }
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserName(): void {
    \org\allbinary\business\user\username\UserName::jclinit();
}

