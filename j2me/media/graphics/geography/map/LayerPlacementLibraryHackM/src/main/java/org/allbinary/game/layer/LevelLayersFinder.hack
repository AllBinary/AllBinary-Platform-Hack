// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class LevelLayersFinder extends \java\lang\Object_ {
    public dynamic $enumerationUtil = null;
    public static bool $jci_LevelLayersFinder = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_LevelLayersFinder) {
            return;
        }
        self::$jci_LevelLayersFinder = true;
        self::$instance = (new \org\allbinary\game\layer\LevelLayersFinder())->jinit_LevelLayersFinder_0();
    }

    public function initFields_LevelLayersFinder(): this {
        $this->enumerationUtil = \org\allbinary\util\EnumerationUtil::getInstance_0();
        return $this;
    }

    public function jinit_LevelLayersFinder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LevelLayersFinder();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function get_1(dynamic $hashtable): dynamic {
        $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
        $list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $enumeration = $hashtable->keys_0();
        $layerHashtableCanBeNull = \JR::nul();
        $integerCanBeNull = \JR::nul();
        $cachedIntegerCanBeNull = \JR::nul();
        while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
            $layerHashtableCanBeNull = $hashtable->get_1($this->enumerationUtil->nextElement_1($enumeration));
            $integerCanBeNull = $layerHashtableCanBeNull->get_1(\org\allbinary\layer\Layer::$ID);
            $cachedIntegerCanBeNull = $smallIntegerSingletonFactory->getAt_1(\JN::intValue_0($integerCanBeNull));
            if ((!$list->contains_1($cachedIntegerCanBeNull))) {
                $list->add_1($cachedIntegerCanBeNull);
            }
        }
        return $list;
    }
}

<<__DynamicallyCallable>>
function jclinit_LevelLayersFinder(): void {
    \org\allbinary\game\layer\LevelLayersFinder::jclinit();
}

