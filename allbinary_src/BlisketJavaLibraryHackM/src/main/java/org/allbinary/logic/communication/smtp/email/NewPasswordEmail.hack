// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\email;

class NewPasswordEmail extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $abeClientInformation = null;
    public dynamic $userInterface = null;
    public dynamic $newPassword = null;
    public static bool $jci_NewPasswordEmail = false;

    public static function jclinit(): void {
        if (self::$jci_NewPasswordEmail) {
            return;
        }
        self::$jci_NewPasswordEmail = true;
    }

    public function initFields_NewPasswordEmail(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_NewPasswordEmail_3(dynamic $abeClientInformation, dynamic $userInterface, dynamic $newPassword): this {
        $this->jinit_Object_0();
        $this->initFields_NewPasswordEmail();
        $this->abeClientInformation = $abeClientInformation;
        $this->userInterface = $userInterface;
        $this->newPassword = $newPassword;
        return $this;
    }
    public function process_0(): void {
        $this->notifyStoreAdmin_0();
        $this->notifyUser_0();
    }
    public function notifyStoreAdmin_0(): void {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->putF_3('notifyStoreAdmin', $this, 'notifyStoreAdmin');
            }
            $emailSubject = ('New Password For User: ' . \JR::s($this->userInterface->getUserName_0()));
            $emailBody = ('New Password: ' . \JR::s($this->newPassword));
            $basicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\AdminEmailInfo())->jinit_AdminEmailInfo_2($emailSubject, $emailBody);
            $emailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($basicEmailInfo);
            $adminUserEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\AdminUserEmailEventHandlerSingletons::getInstance_0()->getInstance_2($this->abeClientInformation, \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$NEWPASSWORD);
            $adminUserEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$NEWPASSWORD, $emailInfo);
        } catch (\Throwable $jxN70757) {
            $jcN70757 = \JR::caught($jxN70757);
            if (($jcN70757 is \java\lang\Exception)) {
                $e = $jcN70757;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'emailAdmin', $e);
            }
            } else {
                throw $jxN70757;
            }
        }
    }
    public function notifyUser_0(): void {
        try {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
                $this->logUtil->putF_3('Email User', $this, 'notifyUser()');
            }
            $subject = 'New Password';
            $body = ('New Password: ' . \JR::s($this->newPassword));
            $basicEmailInfo = (new \org\allbinary\logic\communication\smtp\info\AdminEmailInfo())->jinit_AdminEmailInfo_2($subject, $body);
            $emailInfo = (new \org\allbinary\logic\communication\smtp\info\EmailInfo())->jinit_EmailInfo_1($basicEmailInfo);
            $userEmailEventHandler = \org\allbinary\logic\communication\smtp\event\handler\factory\UserEmailEventHandlerSingletons::getInstance_0()->getInstance_3($this->abeClientInformation, \org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$NEWPASSWORD, $this->userInterface);
            $userEmailEventHandler->receiveEmailInfo_2(\org\allbinary\logic\communication\smtp\event\UserEmailEventNameData::$NEWPASSWORD, $emailInfo);
        } catch (\Throwable $jxN71419) {
            $jcN71419 = \JR::caught($jxN71419);
            if (($jcN71419 is \java\lang\Exception)) {
                $e = $jcN71419;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGINGERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'notifyUser', $e);
            }
            throw \JR::t($e);
            } else {
                throw $jxN71419;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_NewPasswordEmail(): void {
    \org\allbinary\logic\communication\smtp\email\NewPasswordEmail::jclinit();
}

