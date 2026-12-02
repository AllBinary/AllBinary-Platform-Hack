// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class GameFeatureChoiceGroups extends \java\lang\Object_ {
    public dynamic $hashtable = null;
    public static bool $jci_GameFeatureChoiceGroups = false;
    public static dynamic $gameFeatureChoiceGroupsExclusive = null;
    public static dynamic $gameFeatureChoiceGroupsMultiple = null;

    public static function jclinit(): void {
        if (self::$jci_GameFeatureChoiceGroups) {
            return;
        }
        self::$jci_GameFeatureChoiceGroups = true;
        self::$gameFeatureChoiceGroupsExclusive = (new \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups())->jinit_GameFeatureChoiceGroups_0();
        self::$gameFeatureChoiceGroupsMultiple = (new \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups())->jinit_GameFeatureChoiceGroups_0();
    }

    public function initFields_GameFeatureChoiceGroups(): this {
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }
    public function jinit_GameFeatureChoiceGroups_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameFeatureChoiceGroups();
        return $this;
    }
    public static function getExclusiveInstance_0(): dynamic {
        return self::$gameFeatureChoiceGroupsExclusive;
    }
    public static function getMultipleInstance_0(): dynamic {
        return self::$gameFeatureChoiceGroupsMultiple;
    }
    public function get_0(): dynamic {
        return $this->hashtable;
    }
    public function add_2(dynamic $name, dynamic $list): void {
        $this->hashtable->put_2($name, $list);
    }
}

<<__DynamicallyCallable>>
function jclinit_GameFeatureChoiceGroups(): void {
    \org\allbinary\game\configuration\feature\GameFeatureChoiceGroups::jclinit();
}

