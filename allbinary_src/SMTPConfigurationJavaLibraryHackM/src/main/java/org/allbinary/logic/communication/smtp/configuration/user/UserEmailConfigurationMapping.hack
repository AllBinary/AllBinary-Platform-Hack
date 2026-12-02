// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\smtp\configuration\user;

class UserEmailConfigurationMapping extends \java\lang\Object_ implements \org\allbinary\data\tables\TableMappingInterface {
    public dynamic $userEmailConfigurationInterface = null;
    public static bool $jci_UserEmailConfigurationMapping = false;

    public static function jclinit(): void {
        if (self::$jci_UserEmailConfigurationMapping) {
            return;
        }
        self::$jci_UserEmailConfigurationMapping = true;
    }

    public function initFields_UserEmailConfigurationMapping(): this {
        return $this;
    }
    public function jinit_UserEmailConfigurationMapping_1(dynamic $userEmailConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_UserEmailConfigurationMapping();
        $this->userEmailConfigurationInterface = $userEmailConfigurationInterface;
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $hashMap;
    }
    public function getKey_0(): dynamic {
        return \org\allbinary\logic\communication\smtp\configuration\user\UserEmailConfigurationData::$NAME;
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $vector;
    }
}

<<__DynamicallyCallable>>
function jclinit_UserEmailConfigurationMapping(): void {
    \org\allbinary\logic\communication\smtp\configuration\user\UserEmailConfigurationMapping::jclinit();
}

