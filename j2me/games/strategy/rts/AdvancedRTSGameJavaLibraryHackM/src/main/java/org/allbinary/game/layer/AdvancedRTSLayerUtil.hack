// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class AdvancedRTSLayerUtil extends \java\lang\Object_ {
    public static bool $jci_AdvancedRTSLayerUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AdvancedRTSLayerUtil) {
            return;
        }
        self::$jci_AdvancedRTSLayerUtil = true;
        self::$instance = (new \org\allbinary\game\layer\AdvancedRTSLayerUtil())->jinit_AdvancedRTSLayerUtil_0();
    }

    public function initFields_AdvancedRTSLayerUtil(): this {
        return $this;
    }

    public function jinit_AdvancedRTSLayerUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvancedRTSLayerUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function createFakeRTSLayerHashtable_1(dynamic $baseRaceTrackGeographicMap): dynamic {
        $hashtable = \org\allbinary\game\layer\RTSLayerUtil::getInstance_0()->createFakeRTSLayerHashtable_1($baseRaceTrackGeographicMap);
        $hashtable->put_2(\org\allbinary\game\layer\waypoint\WorkWaypoint::$ID, \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(50));
        return $hashtable;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvancedRTSLayerUtil(): void {
    \org\allbinary\game\layer\AdvancedRTSLayerUtil::jclinit();
}

