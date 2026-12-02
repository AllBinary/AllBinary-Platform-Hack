// Generated Code Do Not Modify
namespace org\allbinary\game\layer\pickup;

class CountedPickedUpLayerInterfaceFactoryPool extends \java\lang\Object_ {
    public dynamic $list = null;
    public static bool $jci_CountedPickedUpLayerInterfaceFactoryPool = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_CountedPickedUpLayerInterfaceFactoryPool) {
            return;
        }
        self::$jci_CountedPickedUpLayerInterfaceFactoryPool = true;
        self::$SINGLETON = (new \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactoryPool())->jinit_CountedPickedUpLayerInterfaceFactoryPool_0();
    }

    public function initFields_CountedPickedUpLayerInterfaceFactoryPool(): this {
        return $this;
    }
    public function jinit_CountedPickedUpLayerInterfaceFactoryPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CountedPickedUpLayerInterfaceFactoryPool();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function getList_0(): dynamic {
        return $this->list;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public static function init_0(): void {
        self::$SINGLETON = (new \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactoryPool())->jinit_CountedPickedUpLayerInterfaceFactoryPool_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CountedPickedUpLayerInterfaceFactoryPool(): void {
    \org\allbinary\game\layer\pickup\CountedPickedUpLayerInterfaceFactoryPool::jclinit();
}

