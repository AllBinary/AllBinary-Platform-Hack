// Generated Code Do Not Modify
namespace org\allbinary\game\configuration;

class GameConfigurationSingleton extends \java\lang\Object_ {
    public dynamic $list = null;
    public dynamic $hashtable = null;
    public static bool $jci_GameConfigurationSingleton = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_GameConfigurationSingleton) {
            return;
        }
        self::$jci_GameConfigurationSingleton = true;
        self::$SINGLETON = (new \org\allbinary\game\configuration\GameConfigurationSingleton())->jinit_GameConfigurationSingleton_0();
    }

    public function initFields_GameConfigurationSingleton(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_GameConfigurationSingleton_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameConfigurationSingleton();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }
    public function getInstanceByName_1(dynamic $name): dynamic {
        return $this->hashtable->get_1($name);
    }
    public function getOptionsBasicArrayList_0(): dynamic {
        return $this->list;
    }
    public function add_1(dynamic $gameConfiguration): void {
        $this->list->add_1($gameConfiguration);
    }
    public function getHashtable_0(): dynamic {
        return $this->hashtable;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameConfigurationSingleton(): void {
    \org\allbinary\game\configuration\GameConfigurationSingleton::jclinit();
}

