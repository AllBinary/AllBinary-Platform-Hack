// Generated Code Do Not Modify
namespace org\allbinary\game\configuration\feature;

class InGameFeatureChoiceGroups extends \java\lang\Object_ {
    public dynamic $hashtable = null;
    public static bool $jci_InGameFeatureChoiceGroups = false;
    public static dynamic $gameFeatureChoiceGroupsExclusive = null;
    public static dynamic $gameFeatureChoiceGroupsMultiple = null;

    public static function jclinit(): void {
        if (self::$jci_InGameFeatureChoiceGroups) {
            return;
        }
        self::$jci_InGameFeatureChoiceGroups = true;
        self::$gameFeatureChoiceGroupsExclusive = (new \org\allbinary\game\configuration\feature\InGameFeatureChoiceGroups())->jinit_InGameFeatureChoiceGroups_0();
        self::$gameFeatureChoiceGroupsMultiple = (new \org\allbinary\game\configuration\feature\InGameFeatureChoiceGroups())->jinit_InGameFeatureChoiceGroups_0();
    }

    public function initFields_InGameFeatureChoiceGroups(): this {
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        return $this;
    }
    public function jinit_InGameFeatureChoiceGroups_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InGameFeatureChoiceGroups();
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
function jclinit_InGameFeatureChoiceGroups(): void {
    \org\allbinary\game\configuration\feature\InGameFeatureChoiceGroups::jclinit();
}

