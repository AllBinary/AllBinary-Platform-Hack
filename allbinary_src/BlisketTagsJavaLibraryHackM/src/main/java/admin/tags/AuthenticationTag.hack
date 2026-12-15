// Generated Code Do Not Modify
namespace admin\tags;

class AuthenticationTag extends \tags\CustomTagSupport {
    public dynamic $logUtil = null;
    public dynamic $command = null;
    public dynamic $userName = null;
    public dynamic $password = null;
    public dynamic $newPassword = null;
    public dynamic $roles = null;
    public dynamic $propertiesHashMap = null;
    public static bool $jci_AuthenticationTag = false;

    public static function jclinit(): void {
        if (self::$jci_AuthenticationTag) {
            return;
        }
        self::$jci_AuthenticationTag = true;
    }

    public function initFields_AuthenticationTag(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_AuthenticationTag_0(): this {
        $this->jinit_CustomTagSupport_0();
        $this->initFields_AuthenticationTag();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->userName = $stringUtil->EMPTY_STRING;
        $this->password = $stringUtil->EMPTY_STRING;
        return $this;
    }
    public function setCommand_1(dynamic $command): void {
        $this->command = $command;
    }
    public function setUserName_1(dynamic $userName): void {
        $this->userName = $userName;
    }
    public function setPassword_1(dynamic $value): void {
        $this->password = $value;
    }
    public function setNewPassword_1(dynamic $value): void {
        $this->newPassword = $value;
    }
    public function setRoles_1(dynamic $values): void {
        $this->roles = $values;
    }
    public function changePassword_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationRequestHelperFactory())->jinit_AuthenticationRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('changePassword', null);
            $result = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN72305) {
            $jcN72305 = \JR::caught($jxN72305);
            if (($jcN72305 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72305;
            throw \JR::t($e);
            } else if (($jcN72305 is \java\lang\Exception)) {
                $e = $jcN72305;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'changePassword()', $e);
            }
            return false;
            } else {
                throw $jxN72305;
            }
        }
    }
    public function newPassword_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationRequestHelperFactory())->jinit_AuthenticationRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('newPassword', null);
            $result = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($result);
        } catch (\Throwable $jxN72812) {
            $jcN72812 = \JR::caught($jxN72812);
            if (($jcN72812 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN72812;
            throw \JR::t($e);
            } else if (($jcN72812 is \java\lang\Exception)) {
                $e = $jcN72812;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'newPassword()', $e);
            }
            return false;
            } else {
                throw $jxN72812;
            }
        }
    }
    public function invalidateSession_0(): int {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationHelperFactory())->jinit_AuthenticationHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('invalidateSession', null);
            $resultInteger = $method->invoke_2($anyType, null);
            return \JN::intValue_0($resultInteger);
        } catch (\Throwable $jxN73319) {
            $jcN73319 = \JR::caught($jxN73319);
            if (($jcN73319 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN73319;
            throw \JR::t($e);
            } else if (($jcN73319 is \java\lang\Exception)) {
                $e = $jcN73319;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'invalidateSession()', $e);
            }
            return \javax\servlet\jsp\tagext\TagSupport::$SKIP_BODY;
            } else {
                throw $jxN73319;
            }
        }
    }
    public function isSessionOld_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationHelperFactory())->jinit_AuthenticationHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $method = $helperClass->getMethod_2('isSessionOld', null);
            $resultBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($resultBoolean);
        } catch (\Throwable $jxN73838) {
            $jcN73838 = \JR::caught($jxN73838);
            if (($jcN73838 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN73838;
            throw \JR::t($e);
            } else if (($jcN73838 is \java\lang\Exception)) {
                $e = $jcN73838;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isSessionOld()', $e);
            }
            return false;
            } else {
                throw $jxN73838;
            }
        }
    }
    public function isRoleValid_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationRequestHelperFactory())->jinit_AuthenticationRequestHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $methodParams = \JR::arr(vec[\JR::getClass($this->userName), \JR::getClass($this->password), \JR::getClass($this->roles)]);
            $method = $addressHelperClass->getMethod_2('isRoleValid', $methodParams);
            $methodArgs = \JR::arr(vec[$this->userName, $this->password, $this->roles]);
            $resultBoolean = $method->invoke_2($anyType, $methodArgs);
            return \JN::booleanValue_0($resultBoolean);
        } catch (\Throwable $jxN74345) {
            $jcN74345 = \JR::caught($jxN74345);
            if (($jcN74345 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN74345;
            throw \JR::t($e);
            } else if (($jcN74345 is \java\lang\Exception)) {
                $e = $jcN74345;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isRoleValid()', $e);
            }
            return false;
            } else {
                throw $jxN74345;
            }
        }
    }
    public function validRole_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationHelperFactory())->jinit_AuthenticationHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('validRole', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN75030) {
            $jcN75030 = \JR::caught($jxN75030);
            if (($jcN75030 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN75030;
            throw \JR::t($e);
            } else if (($jcN75030 is \java\lang\Exception)) {
                $e = $jcN75030;
            $error = 'Failed to set valid role';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'validRole()', $e);
            }
            return $error;
            } else {
                throw $jxN75030;
            }
        }
    }
    public function invalidRole_0(): dynamic {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationHelperFactory())->jinit_AuthenticationHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('invalidRole', null);
            $result = $method->invoke_2($anyType, null);
            return $result;
        } catch (\Throwable $jxN75568) {
            $jcN75568 = \JR::caught($jxN75568);
            if (($jcN75568 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN75568;
            throw \JR::t($e);
            } else if (($jcN75568 is \java\lang\Exception)) {
                $e = $jcN75568;
            $error = 'Failed to set role invalid';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'invalidRole()', $e);
            }
            return $error;
            } else {
                throw $jxN75568;
            }
        }
    }
    public function isAuthenticationSessionValid_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationHelperFactory())->jinit_AuthenticationHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $methodParams = \JR::arr(vec[\JR::getClass($this->roles)]);
            $method = $addressHelperClass->getMethod_2('isAuthenticationSessionValid', $methodParams);
            $methodArgs = \JR::arr(vec[$this->roles]);
            $resultBoolean = $method->invoke_2($anyType, $methodArgs);
            return \JN::booleanValue_0($resultBoolean);
        } catch (\Throwable $jxN76106) {
            $jcN76106 = \JR::caught($jxN76106);
            if (($jcN76106 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN76106;
            throw \JR::t($e);
            } else if (($jcN76106 is \java\lang\Exception)) {
                $e = $jcN76106;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isAuthenticationSessionValid()', $e);
            }
            return false;
            } else {
                throw $jxN76106;
            }
        }
    }
    public function processIfNewLogin_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationHelperFactory())->jinit_AuthenticationHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $helperClass = \JR::getClass($anyType);
            $methodParams = \JR::arr(vec[\JR::getClass($this->userName), \JR::getClass($this->password)]);
            $method = $helperClass->getMethod_2('processIfNewLogin', $methodParams);
            $methodArgs = \JR::arr(vec[$this->userName, $this->password]);
            $resultBoolean = $method->invoke_2($anyType, $methodArgs);
            return \JN::booleanValue_0($resultBoolean);
        } catch (\Throwable $jxN76731) {
            $jcN76731 = \JR::caught($jxN76731);
            if (($jcN76731 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN76731;
            throw \JR::t($e);
            } else if (($jcN76731 is \java\lang\Exception)) {
                $e = $jcN76731;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'processIfNewLogin()', $e);
            }
            return false;
            } else {
                throw $jxN76731;
            }
        }
    }
    public function processInvalidation_0(): bool {
        try {
            $anyType = (new \admin\taghelpers\AuthenticationHelperFactory())->jinit_AuthenticationHelperFactory_0()->getInstance_2($this->propertiesHashMap, $this->pageContext);
            $addressHelperClass = \JR::getClass($anyType);
            $method = $addressHelperClass->getMethod_2('processInvalidation', null);
            $resultBoolean = $method->invoke_2($anyType, null);
            return \JN::booleanValue_0($resultBoolean);
        } catch (\Throwable $jxN77386) {
            $jcN77386 = \JR::caught($jxN77386);
            if (($jcN77386 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN77386;
            throw \JR::t($e);
            } else if (($jcN77386 is \java\lang\Exception)) {
                $e = $jcN77386;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'isSetToInvalidate()', $e);
            }
            return false;
            } else {
                throw $jxN77386;
            }
        }
    }
    public function doStartTag_0(): int {
        try {
            $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                $request = $this->pageContext->getRequest_0();
                $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
                $stringBuffer->append_1(' Request URI: ');
                $stringBuffer->append_1($request->getRequestURI_0());
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->tagStrings->DO_START_TAG);
            }
            if (($this->command !== null)) {
                $this->propertiesHashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
                if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$NEWPASSWORD) == 0)) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                        $this->logUtil->putF_3('New Password', $this, $this->tagStrings->DO_START_TAG);
                    }
                    if ((!$this->newPassword_0())) {
                        $this->pageContext->getOut_0()->print_1('New Password Request Failed.<p/>');
                        return static::$EVAL_BODY_INCLUDE;
                    } else {
                        $this->pageContext->getOut_0()->print_1('New Password Was Sent.<p/>');
                        return static::$SKIP_BODY;
                    }
                } else if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$CHANGEPASSWORD) == 0)) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                        $this->logUtil->putF_3('Change Password', $this, $this->tagStrings->DO_START_TAG);
                    }
                    if ((!$this->changePassword_0())) {
                        $this->pageContext->getOut_0()->print_1('Password Change Attempt Failed.<p/>');
                        return static::$EVAL_BODY_INCLUDE;
                    } else {
                        $this->pageContext->getOut_0()->print_1('Password Changed Successfully.<p/>');
                        return static::$SKIP_BODY;
                    }
                } else if ((\JS::compareTo_1($this->command, \org\allbinary\logic\communication\http\request\session\WeblisketSessionData::$INVALIDATESESSION) == 0)) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                        $this->logUtil->putF_3('INVALIDATESESSION', $this, $this->tagStrings->DO_START_TAG);
                    }
                    return $this->invalidateSession_0();
                } else {
                    if ($this->isSessionOld_0()) {
                        if ($this->processInvalidation_0()) {
                            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                                $this->logUtil->putF_3('Processing Invalidation', $this, $this->tagStrings->DO_START_TAG);
                            }
                            $this->pageContext->getOut_0()->print_1('Please login again.<p>');
                            if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return \javax\servlet\jsp\tagext\TagSupport::$SKIP_BODY;
                            } else {
                                return \javax\servlet\jsp\tagext\TagSupport::$EVAL_BODY_INCLUDE;
                            }
                        } else {
                            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                                $this->logUtil->putF_3('Preparing session for invalidation', $this, $this->tagStrings->DO_START_TAG);
                            }
                            if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return \javax\servlet\jsp\tagext\TagSupport::$SKIP_BODY;
                            } else {
                                return \javax\servlet\jsp\tagext\TagSupport::$EVAL_BODY_INCLUDE;
                            }
                        }
                    }
                    if ((((((($this->userName === null) || (\JS::compareTo_1($this->userName, $stringUtil->EMPTY_STRING) == 0))) && ((($this->password === null) || (\JS::compareTo_1($this->password, $stringUtil->EMPTY_STRING) == 0)))) && ($this->roles !== null)) && $this->isAuthenticationSessionValid_0())) {
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                            $this->logUtil->putF_3('Authenticated session is valid', $this, $this->tagStrings->DO_START_TAG);
                        }
                        if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$PROCESSBODYIFAUTHENTICATED) == 0)) {
                            return \javax\servlet\jsp\tagext\TagSupport::$EVAL_BODY_INCLUDE;
                        } else {
                            return \javax\servlet\jsp\tagext\TagSupport::$SKIP_BODY;
                        }
                    }
                    if (((($this->userName !== null) && ($this->password !== null)) && $this->processIfNewLogin_0())) {
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                            $this->logUtil->putF_3('Processing new login.', $this, $this->tagStrings->DO_START_TAG);
                        }
                        if ($this->isRoleValid_0()) {
                            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                                $this->logUtil->putF_3('Role is valid - Processing new login', $this, $this->tagStrings->DO_START_TAG);
                            }
                            $this->pageContext->getOut_0()->print_1($this->validRole_0());
                            if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return static::$EVAL_BODY_INCLUDE;
                            } else {
                                return static::$SKIP_BODY;
                            }
                        } else {
                            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                                $this->logUtil->putF_3('Role is not valid - Processing new login', $this, $this->tagStrings->DO_START_TAG);
                            }
                            $this->pageContext->getOut_0()->print_1($this->invalidRole_0());
                            if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$PROCESSBODYIFAUTHENTICATED) == 0)) {
                                return static::$SKIP_BODY;
                            } else {
                                return static::$EVAL_BODY_INCLUDE;
                            }
                        }
                    } else {
                        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                            $this->logUtil->putF_3('Invalid Login', $this, $this->tagStrings->DO_START_TAG);
                        }
                        if ((((($this->userName !== null) && (\JS::compareTo_1($this->userName, $stringUtil->EMPTY_STRING) != 0)) && ($this->password !== null)) && (\JS::compareTo_1($this->password, $stringUtil->EMPTY_STRING) != 0))) {
                            $this->pageContext->getOut_0()->print_1('Sorry your username and/or password is invalid.<p/>');
                        }
                    }
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->JSPTAG)) {
                        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Major authentication error - userName: ')->append_1($this->userName)->append_1(' Password: ')->append_1($this->password)->append_1(' Command: ')->append_1($this->command)->toString_0(), $this, $this->tagStrings->DO_START_TAG);
                    }
                    if ((\JS::compareTo_1($this->command, \org\allbinary\globals\GLOBALS2::$PROCESSBODYIFAUTHENTICATED) == 0)) {
                        return \javax\servlet\jsp\tagext\TagSupport::$SKIP_BODY;
                    } else {
                        return \javax\servlet\jsp\tagext\TagSupport::$EVAL_BODY_INCLUDE;
                    }
                }
            }
            return static::$SKIP_BODY;
        } catch (\Throwable $jxN77893) {
            $jcN77893 = \JR::caught($jxN77893);
            if (($jcN77893 is \org\allbinary\logic\system\security\licensing\LicensingException)) {
                $e = $jcN77893;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagLicensingRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else if (($jcN77893 is \java\lang\Exception)) {
                $e = $jcN77893;
            \org\allbinary\logic\communication\http\request\AbResponseHandler::sendJspTagRedirect_2($this->pageContext, $e);
            return static::$SKIP_BODY;
            } else {
                throw $jxN77893;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AuthenticationTag(): void {
    \admin\tags\AuthenticationTag::jclinit();
}

