// Generated Code Do Not Modify
namespace org\allbinary\game\combat\destroy\event;

class DestroyEventCircularStaticPool extends \java\lang\Object_ {
    public dynamic $EVENT_POOL = null;
    public static bool $jci_DestroyEventCircularStaticPool = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DestroyEventCircularStaticPool) {
            return;
        }
        self::$jci_DestroyEventCircularStaticPool = true;
        self::$instance = (new \org\allbinary\game\combat\destroy\event\DestroyEventCircularStaticPool())->jinit_DestroyEventCircularStaticPool_0();
    }

    public function initFields_DestroyEventCircularStaticPool(): this {
        $this->EVENT_POOL = (new \org\allbinary\logic\util\event\AllBinaryEventCircularPool())->jinit_AllBinaryEventCircularPool_1(20);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_DestroyEventCircularStaticPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_DestroyEventCircularStaticPool();
        return $this;
    }
    public function init_1(dynamic $combatGameCanvas): void {
        $this->EVENT_POOL->initAllBinaryEventCircularPool_1((new \org\allbinary\game\combat\destroy\event\DestroyEventFactory())->jinit_DestroyEventFactory_1($combatGameCanvas));
    }
    public function getInstanceForLayer_1(dynamic $layerInterface): dynamic {
        $destroyedEvent = $this->EVENT_POOL->getNextInstance_0();
        $destroyedEvent->setLayerInterfaceForCircularStaticPool_1($layerInterface);
        return $destroyedEvent;
    }
}

<<__DynamicallyCallable>>
function jclinit_DestroyEventCircularStaticPool(): void {
    \org\allbinary\game\combat\destroy\event\DestroyEventCircularStaticPool::jclinit();
}

