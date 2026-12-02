// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user;

class UserEmailConfiguration extends \java\lang\Object_ implements \org\allbinary\logic\communication\smtp\configuration\user\UserEmailConfigurationInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $userEmailEventsConfigurationInterface = null;
    public static bool $jci_UserEmailConfiguration = false;

    public static function jclinit(): void {
        if (self::$jci_UserEmailConfiguration) {
            return;
        }
        self::$jci_UserEmailConfiguration = true;
    }

    public function initFields_UserEmailConfiguration(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_UserEmailConfiguration_0(): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailConfiguration();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->setUserEmailEventsConfigurationInterface_1((new \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventsConfiguration())->jinit_UserEmailEventsConfiguration_0());
        return $this;
    }
    public function jinit_UserEmailConfiguration_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailConfiguration();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->EMAILLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->CONSTRUCTOR, $this, $this->commonStrings->CONSTRUCTOR);
        }
        $this->setUserEmailEventsConfigurationInterface_1((new \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventsConfiguration())->jinit_UserEmailEventsConfiguration_1($hashMap));
        return $this;
    }
    public function getUserEmailEventsConfigurationInterface_0(): dynamic {
        return $this->userEmailEventsConfigurationInterface;
    }
    public function setUserEmailEventsConfigurationInterface_1(dynamic $userEmailEventsConfigurationInterface): void {
        $this->userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailConfiguration(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\UserEmailConfiguration::jclinit();
}

