// Generated Code Do Not Modify
namespace org\allbinary\game\tracking;

class GenericTrackingLayerCircularStaticPool extends \org\allbinary\layer\AllBinaryLayerCircularPool {
    public static bool $jci_GenericTrackingLayerCircularStaticPool = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_GenericTrackingLayerCircularStaticPool) {
            return;
        }
        self::$jci_GenericTrackingLayerCircularStaticPool = true;
        self::$SINGLETON = (new \org\allbinary\game\tracking\GenericTrackingLayerCircularStaticPool())->jinit_GenericTrackingLayerCircularStaticPool_0();
    }

    public function initFields_GenericTrackingLayerCircularStaticPool(): this {
        return $this;
    }
    public function jinit_GenericTrackingLayerCircularStaticPool_0(): this {
        $this->jinit_AllBinaryLayerCircularPool_0();
        $this->initFields_GenericTrackingLayerCircularStaticPool();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_GenericTrackingLayerCircularStaticPool(): void {
    \org\allbinary\game\tracking\GenericTrackingLayerCircularStaticPool::jclinit();
}

