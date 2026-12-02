// Generated Code Do Not Modify
namespace org\allbinary\business\context\configuration;

class ContextConfigurationTableMapping extends \java\lang\Object_ implements \org\allbinary\data\tables\TableMappingInterface {
    public dynamic $contextConfigurationInterface = null;
    public static bool $jci_ContextConfigurationTableMapping = false;

    public static function jclinit(): void {
        if (self::$jci_ContextConfigurationTableMapping) {
            return;
        }
        self::$jci_ContextConfigurationTableMapping = true;
    }

    public function initFields_ContextConfigurationTableMapping(): this {
        return $this;
    }
    public function jinit_ContextConfigurationTableMapping_1(dynamic $contextConfigurationInterface): this {
        $this->jinit_Object_0();
        $this->initFields_ContextConfigurationTableMapping();
        $this->contextConfigurationInterface = $contextConfigurationInterface;
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        return $hashMap;
    }
    public function getKey_0(): dynamic {
        return \org\allbinary\business\context\configuration\ContextConfigurationData::getInstance_0()->NAME;
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $vector;
    }
}

<<__DynamicallyCallable>>
function jclinit_ContextConfigurationTableMapping(): void {
    \org\allbinary\business\context\configuration\ContextConfigurationTableMapping::jclinit();
}

