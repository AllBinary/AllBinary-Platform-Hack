// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\pickup\points;

class PointsResources extends \java\lang\Object_ {
    public dynamic $RESOURCE = null;
    public dynamic $RESOURCE_2 = null;
    public dynamic $RESOURCE_3 = null;
    public dynamic $RESOURCE_4 = null;
    public static bool $jci_PointsResources = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_PointsResources) {
            return;
        }
        self::$jci_PointsResources = true;
        self::$SINGLETON = (new \org\allbinary\game\ag\layer\pickup\points\PointsResources())->jinit_PointsResources_0();
    }

    public function initFields_PointsResources(): this {
        $this->RESOURCE = 'points_drop_20_by_20.png';
        $this->RESOURCE_2 = 'points_2_drop_20_by_20.png';
        $this->RESOURCE_3 = 'points_3_drop_20_by_20.png';
        $this->RESOURCE_4 = 'points_4_drop_20_by_20.png';
        return $this;
    }
    public function jinit_PointsResources_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PointsResources();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_PointsResources(): void {
    \org\allbinary\game\ag\layer\pickup\points\PointsResources::jclinit();
}

