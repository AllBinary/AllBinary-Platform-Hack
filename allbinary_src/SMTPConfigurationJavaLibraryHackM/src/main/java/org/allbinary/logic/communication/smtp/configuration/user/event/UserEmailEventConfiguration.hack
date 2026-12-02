// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user\event;

class UserEmailEventConfiguration extends \java\lang\Object_ implements \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationInterface {
    public dynamic $logUtil = null;
    public dynamic $name = null;
    public dynamic $eventListenerClassPath = null;
    public static bool $jci_UserEmailEventConfiguration = false;

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventConfiguration) {
            return;
        }
        self::$jci_UserEmailEventConfiguration = true;
    }

    public function initFields_UserEmailEventConfiguration(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_UserEmailEventConfiguration_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventConfiguration();
        $this->setName_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        $this->setEventListenerClassPath_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $this->logUtil->putF_3('New', $this, ' Constructor');
        }
        return $this;
    }
    public function jinit_UserEmailEventConfiguration_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventConfiguration();
        $this->setName_1($hashMap->get_1(\org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationData::$NAME));
        $this->setEventListenerClassPath_1($hashMap->get_1(\org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationData::$LISTENER_CLASSPATH));
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $this->logUtil->putF_3(('Log: ' . \JR::str($this->log_0())), $this, ' Constructor');
        }
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getEventListenerClassPath_0(): dynamic {
        return $this->eventListenerClassPath;
    }
    public function setEventListenerClassPath_1(dynamic $eventListenerClassPath): void {
        $this->eventListenerClassPath = $eventListenerClassPath;
    }
    public function log_0(): dynamic {
        return (((("\nUser Email Event Log Info:" . "\nName: ") . \JR::s($this->getName_0())) . "\nEventListenerClassPath: ") . \JR::str($this->getEventListenerClassPath_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventConfiguration(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfiguration::jclinit();
}

