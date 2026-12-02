// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user\event;

class UserEmailEventConfigurationMapping extends \java\lang\Object_ implements \org\allbinary\data\tables\TableMappingInterface {
    public dynamic $userEmailEventConfigurationInterface = null;
    public static bool $jci_UserEmailEventConfigurationMapping = false;

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventConfigurationMapping) {
            return;
        }
        self::$jci_UserEmailEventConfigurationMapping = true;
    }

    public function initFields_UserEmailEventConfigurationMapping(): this {
        return $this;
    }
    public function jinit_UserEmailEventConfigurationMapping_1(dynamic $userEmailEventConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventConfigurationMapping();
        $this->userEmailEventConfigurationInterface = $userEmailEventConfigurationInterface;
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationData::$NAME, $this->userEmailEventConfigurationInterface->getName_0());
        $hashMap->put_2(\org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationData::$LISTENER_CLASSPATH, $this->userEmailEventConfigurationInterface->getEventListenerClassPath_0());
        return $hashMap;
    }
    public function getKey_0(): dynamic {
        return \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationData::$NAME;
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $vector->add_1($this->userEmailEventConfigurationInterface->getName_0());
        $vector->add_1($this->userEmailEventConfigurationInterface->getEventListenerClassPath_0());
        return $vector;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventConfigurationMapping(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventConfigurationMapping::jclinit();
}

