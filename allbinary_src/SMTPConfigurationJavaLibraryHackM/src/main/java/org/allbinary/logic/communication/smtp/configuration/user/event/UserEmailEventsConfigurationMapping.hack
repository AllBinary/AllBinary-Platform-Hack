// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user\event;

class UserEmailEventsConfigurationMapping extends \java\lang\Object_ implements \org\allbinary\data\tables\TableMappingInterface {
    public dynamic $userEmailEventsConfigurationInterface = null;
    public static bool $jci_UserEmailEventsConfigurationMapping = false;

    public static function jclinit(): void {
        if (self::$jci_UserEmailEventsConfigurationMapping) {
            return;
        }
        self::$jci_UserEmailEventsConfigurationMapping = true;
    }

    public function initFields_UserEmailEventsConfigurationMapping(): this {
        return $this;
    }
    public function jinit_UserEmailEventsConfigurationMapping_1(dynamic $userEmailEventsConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailEventsConfigurationMapping();
        $this->userEmailEventsConfigurationInterface = $userEmailEventsConfigurationInterface;
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $hashMap;
    }
    public function getKey_0(): dynamic {
        return \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventsConfigurationData::$NAME;
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $vector;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailEventsConfigurationMapping(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\event\UserEmailEventsConfigurationMapping::jclinit();
}

