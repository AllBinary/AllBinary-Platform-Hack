// Generated Code Do Not Modify
namespace admin\taghelpers;

class AuthenticationRequestHelper extends \admin\taghelpers\TagHelper {
    public dynamic $logUtil = null;
    public dynamic $abeClientInformation = null;
    public dynamic $weblisketSession = null;
    public dynamic $request = null;
    public static bool $jci_AuthenticationRequestHelper = false;

    public static function jclinit(): void {
        if (self::$jci_AuthenticationRequestHelper) {
            return;
        }
        self::$jci_AuthenticationRequestHelper = true;
    }

    public function initFields_AuthenticationRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abeClientInformation = \org\allbinary\logic\system\security\licensing\ServiceClientInformationInterfaceFactory::getInstance_0();
        return $this;
    }
    public function jinit_AuthenticationRequestHelper_2_HashMap_PageContext(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_TagHelper_0();
        $this->initFields_AuthenticationRequestHelper();
        $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $pageContext);
        $this->request = $pageContext->getRequest_0();
        return $this;
    }
    public function jinit_AuthenticationRequestHelper_2_HashMap_HttpServletRequest(dynamic $hashMap, dynamic $httpServletRequest): this {
        $this->jinit_TagHelper_0();
        $this->initFields_AuthenticationRequestHelper();
        $this->weblisketSession = (new \org\allbinary\logic\communication\http\request\session\WeblisketSession())->jinit_WeblisketSession_2($hashMap, $httpServletRequest);
        $this->request = $httpServletRequest;
        return $this;
    }
    public function generateNewPassword_0(): dynamic {
        if ((($this->weblisketSession !== null) && ($this->weblisketSession->getId_0() !== null))) {
            $startIndex = \JS::length_0($this->weblisketSession->getId_0());
            if (($startIndex >= 8)) {
                return \JS::substring_1($this->weblisketSession->getId_0(), \JR::i32($startIndex - 8));
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Error Generating New Password'));
            }
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Session Available For Generating New Password'));
        }
    }
    public function newPassword_0(): dynamic {
        try {
            $userName = $this->request->getParameter_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLEUSERNAME);
            $email = $this->request->getParameter_1(\org\allbinary\business\user\UserData::$MAINEMAIL);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3(('Generating New Password For: ' . \JR::s($userName)), $this, 'newPassword()');
            }
            $userEntityInterface = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0();
            $userInterface = $userEntityInterface->getUser_1($userName);
            if ((\JS::compareTo_1($userInterface->getMainEmail_0(), $email) != 0)) {
                if ((($userInterface->getSecondaryEmail_0() !== null) && (\JS::compareTo_1($userInterface->getSecondaryEmail_0(), $email) != 0))) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                        $this->logUtil->putF_3('Requested Email Is Not In User Profile', $this, 'newPassword()');
                    }
                    return false;
                }
            }
            $newPassword = $this->generateNewPassword_0();
            $userInterface->setPassword_1($newPassword);
            $newPasswordHashMap = $userInterface->toPasswordHashMap_0();
            \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->update_2($userName, $newPasswordHashMap);
            (new \org\allbinary\logic\communication\smtp\email\NewPasswordEmail())->jinit_NewPasswordEmail_3($this->abeClientInformation, $userInterface, $newPassword)->process_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3(('Generated New Password For: ' . \JR::s($userName)), $this, 'newPassword()');
            }
            return true;
        } catch (\Throwable $jxN73378) {
            $jcN73378 = \JR::caught($jxN73378);
            if (($jcN73378 is \java\lang\Exception)) {
                $e = $jcN73378;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'newPassword()', $e);
            }
            return false;
            } else {
                throw $jxN73378;
            }
        }
    }
    public function changePassword_0(): dynamic {
        try {
            $userName = $this->request->getParameter_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLEUSERNAME);
            $passwordString = $this->request->getParameter_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLEPASSWORD);
            $newPassword = $this->request->getParameter_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLENEWPASSWORD);
            $newReenteredPassword = $this->request->getParameter_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLEREENTERNEWPASSWORD);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3(('Changing Password For User: ' . \JR::s($userName)), $this, 'changePassword()');
            }
            $password = (new \org\allbinary\business\user\password\Password())->jinit_Password_1($newPassword);
            if ((!\JV::booleanValue_0($password->isValid_0()))) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                    $this->logUtil->putF_3('New Password Is Not Valid', $this, 'changePassword()');
                }
                return false;
            }
            if ((\JS::compareTo_1($newPassword, $newReenteredPassword) != 0)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                    $this->logUtil->putF_3('New Password Fields Do Not Match', $this, 'changePassword()');
                }
                return false;
            }
            $sessionPassword = $this->weblisketSession->getPassword_0();
            $userEntityInterface = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0();
            $userInterface = $userEntityInterface->getUser_1($userName);
            $login = $userEntityInterface->login_2($userName, $passwordString);
            if ((\JS::compareTo_1($login, \org\allbinary\globals\GLOBALS2::$LOGINSUCCESS) == 0)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                    $this->logUtil->putF_3('Authentication Successful', $this, 'changePassword()');
                }
                $newPasswordHashMap = $password->toHashMap_1(null);
                \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0()->update_2($userName, $newPasswordHashMap);
                (new \org\allbinary\logic\communication\smtp\email\NewPasswordEmail())->jinit_NewPasswordEmail_3($this->abeClientInformation, $userInterface, $newPassword)->process_0();
                return true;
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $this->logUtil->putF_3('Authentication Failed', $this, 'changePassword()');
            }
            return false;
        } catch (\Throwable $jxN74547) {
            $jcN74547 = \JR::caught($jxN74547);
            if (($jcN74547 is \java\lang\Exception)) {
                $e = $jcN74547;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4('Authentication Failed', $this, 'changePassword()', $e);
            }
            return false;
            } else {
                throw $jxN74547;
            }
        }
    }
    public function isRoleValid_3(dynamic $userName, dynamic $password, dynamic $roles): dynamic {
        try {
            $userEntityInterface = \org\allbinary\data\tables\user\UserEntityFactory::getInstance_0();
            $userInterface = $userEntityInterface->getUser_1($userName);
            if (($userInterface->getRole_0() === null)) {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                    $this->logUtil->putF_3(((('Role is null: ' . \JR::str($userInterface->getRole_0())) . ' Valid Roles: ') . \JR::s($roles->toString_0())), $this, 'isRoleValid()');
                }
                return false;
            }
            $basicUserRoleArray = $roles->toArray_0();
            $size = \JR::alen($basicUserRoleArray);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $nextRole = $basicUserRoleArray->a[$index];
                if (\JV::equals_1($userInterface->getRole_0()->getBasicUserRole_0(), $nextRole)) {
                    $userInterface->validateSession_1($this->weblisketSession);
                    $this->request->removeAttribute_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLEUSERNAME);
                    $this->request->removeAttribute_1(\org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$REMOVABLEPASSWORD);
                    return true;
                }
            }
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1('Role is not valid: ');
                $stringBuffer->append_1(\JV::toString_0($userInterface->getRole_0()));
                $stringBuffer->append_1(' Valid Roles: ');
                $stringBuffer->append_1($roles->toString_0());
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'isRoleValid()');
            }
            return false;
        } catch (\Throwable $jxN76150) {
            $jcN76150 = \JR::caught($jxN76150);
            if (($jcN76150 is \java\lang\Exception)) {
                $e = $jcN76150;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isRoleValid()', $e);
            }
            return false;
            } else {
                throw $jxN76150;
            }
        }
    }
    public function jinit_AuthenticationRequestHelper_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && (\JR::isA($a2, 'PageContext') || $a2 === null)) {
            return $this->jinit_AuthenticationRequestHelper_2_HashMap_PageContext($a1, $a2);
        }
        if ((\JR::isA($a1, 'HashMap') || $a1 === null) && (\JR::isA($a2, 'HttpServletRequest') || $a2 === null)) {
            return $this->jinit_AuthenticationRequestHelper_2_HashMap_HttpServletRequest($a1, $a2);
        }
        return $this->jinit_AuthenticationRequestHelper_2_HashMap_PageContext($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_AuthenticationRequestHelper(): void {
    \admin\taghelpers\AuthenticationRequestHelper::jclinit();
}

