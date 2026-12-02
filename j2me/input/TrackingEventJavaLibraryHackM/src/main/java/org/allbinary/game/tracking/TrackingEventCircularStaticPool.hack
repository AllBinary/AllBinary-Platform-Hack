// Generated Code Do Not Modify
namespace org\allbinary\game\tracking;

class TrackingEventCircularStaticPool extends \java\lang\Object_ {
    public dynamic $EVENT_POOL = null;
    public static bool $jci_TrackingEventCircularStaticPool = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TrackingEventCircularStaticPool) {
            return;
        }
        self::$jci_TrackingEventCircularStaticPool = true;
        self::$instance = (new \org\allbinary\game\tracking\TrackingEventCircularStaticPool())->jinit_TrackingEventCircularStaticPool_0();
    }

    public function initFields_TrackingEventCircularStaticPool(): this {
        $this->EVENT_POOL = (new \org\allbinary\logic\util\event\AllBinaryEventCircularPool())->jinit_AllBinaryEventCircularPool_1(20);
        return $this;
    }

    public function jinit_TrackingEventCircularStaticPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TrackingEventCircularStaticPool();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function init_0(): void {
        $this->EVENT_POOL->initAllBinaryEventCircularPool_1((new \org\allbinary\game\tracking\TrackingEventFactory())->jinit_TrackingEventFactory_0());
    }
    public function getNextInstance_1(dynamic $layerInterface): dynamic {
        $trackingEvent = $this->EVENT_POOL->getNextInstance_0();
        $trackingEvent->setLayerInterfaceForCircularStaticPool_1($layerInterface);
        return $trackingEvent;
    }
}

<<__DynamicallyCallable>>
function jclinit_TrackingEventCircularStaticPool(): void {
    \org\allbinary\game\tracking\TrackingEventCircularStaticPool::jclinit();
}

