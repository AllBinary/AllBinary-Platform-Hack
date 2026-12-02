// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\server;

class EmailServerConfiguration extends \java\lang\Object_ implements \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationInterface {
    public dynamic $logUtil = null;
    public dynamic $accountName = null;
    public dynamic $password = null;
    public dynamic $smtpServer = null;
    public static bool $jci_EmailServerConfiguration = false;

    public static function jclinit(): void {
        if (self::$jci_EmailServerConfiguration) {
            return;
        }
        self::$jci_EmailServerConfiguration = true;
    }

    public function initFields_EmailServerConfiguration(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_EmailServerConfiguration_0(): this {
        $this->jinit_Object_0();
        $this->initFields_EmailServerConfiguration();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->putF_3($commonStrings->START, $this, $commonStrings->CONSTRUCTOR);
        }
        $this->setSmtpServer_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        return $this;
    }
    public function jinit_EmailServerConfiguration_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_EmailServerConfiguration();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->putF_3($commonStrings->START, $this, 'EmailServerConfiguration(HashMap)');
        }
        $this->setAccountName_1($hashMap->get_1(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$ACCOUNT));
        $this->setPassword_1($hashMap->get_1(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$PASSWORD));
        $this->setSmtpServer_1($hashMap->get_1(\org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfigurationData::$SERVER));
        $this->log_0();
        return $this;
    }
    public function jinit_EmailServerConfiguration_3(dynamic $account, dynamic $password, dynamic $server): this {
        $this->jinit_Object_0();
        $this->initFields_EmailServerConfiguration();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->putF_3($commonStrings->START, $this, 'EmailServerConfiguration(HashMap)');
        }
        $this->setAccountName_1($account);
        $this->setPassword_1($password);
        $this->setSmtpServer_1($server);
        $this->log_0();
        return $this;
    }
    public function setSmtpServer_1(dynamic $value): void {
        $this->smtpServer = $value;
    }
    public function getSmtpServer_0(): dynamic {
        return $this->smtpServer;
    }
    public function getAccountName_0(): dynamic {
        return $this->accountName;
    }
    public function setAccountName_1(dynamic $accountName): void {
        $this->accountName = $accountName;
    }
    public function getPassword_0(): dynamic {
        return $this->password;
    }
    public function setPassword_1(dynamic $password): void {
        $this->password = $password;
    }
    public function log_0(): void {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $this->logUtil->putF_3($this->toString_0(), $this, 'EmailServerConfiguration');
        }
    }
    public function toString_0(): dynamic {
        return (((((("Email Server Configuration:\n" . "Smtp Server: \n") . \JR::str($this->getSmtpServer_0())) . "\nAccount Name: ") . \JR::str($this->getAccountName_0())) . "\nPassword: ") . \JR::str($this->getPassword_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_EmailServerConfiguration(): void {
    \org\allbinary\logic\communication\smtp\configuration\server\EmailServerConfiguration::jclinit();
}

