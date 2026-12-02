// Generated Code Do Not Modify
namespace org\allbinary\game\terrain;

class TerrainEventCircularStaticPool extends \java\lang\Object_ {
    public dynamic $EVENT_POOL = null;
    public static bool $jci_TerrainEventCircularStaticPool = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TerrainEventCircularStaticPool) {
            return;
        }
        self::$jci_TerrainEventCircularStaticPool = true;
        self::$instance = (new \org\allbinary\game\terrain\TerrainEventCircularStaticPool())->jinit_TerrainEventCircularStaticPool_0();
    }

    public function initFields_TerrainEventCircularStaticPool(): this {
        $this->EVENT_POOL = (new \org\allbinary\logic\util\event\AllBinaryEventCircularPool())->jinit_AllBinaryEventCircularPool_1(20);
        return $this;
    }

    public function jinit_TerrainEventCircularStaticPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TerrainEventCircularStaticPool();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
        $this->EVENT_POOL->initAllBinaryEventCircularPool_1((new \org\allbinary\game\terrain\TerrainEventFactory())->jinit_TerrainEventFactory_0());
    }
    public function getNext_1(dynamic $basicTerrainInfo): dynamic {
        $trackingEvent = $this->EVENT_POOL->getNextInstance_0();
        $trackingEvent->setBasicTerrainInfoForCircularStaticPool_1($basicTerrainInfo);
        return $trackingEvent;
    }
}

<<__DynamicallyCallable>>
function jclinit_TerrainEventCircularStaticPool(): void {
    \org\allbinary\game\terrain\TerrainEventCircularStaticPool::jclinit();
}

