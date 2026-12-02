// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\weapon\mine;

class MineLayerCircularStaticPool extends \java\lang\Object_ {
    public static bool $jci_MineLayerCircularStaticPool = false;
    public static dynamic $WEAPON_LAYER_CIRCULAR_STATIC_POOL = null;

    public static function jclinit(): void {
        if (self::$jci_MineLayerCircularStaticPool) {
            return;
        }
        self::$jci_MineLayerCircularStaticPool = true;
        self::$WEAPON_LAYER_CIRCULAR_STATIC_POOL = (new \org\allbinary\game\layer\weapon\WeaponLayerCircularPool())->jinit_WeaponLayerCircularPool_0();
    }

    public function initFields_MineLayerCircularStaticPool(): this {
        return $this;
    }

    public function jinit_MineLayerCircularStaticPool_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MineLayerCircularStaticPool();
        return $this;
    }
    public static function init_1(dynamic $viewPositionFactoryInterface): void {
        \org\allbinary\game\ag\layer\weapon\mine\MineCountedPickedUpLayerInterfaceFactory::init_0();
        self::$WEAPON_LAYER_CIRCULAR_STATIC_POOL->initAllBinaryLayerCircularPool_2((new \org\allbinary\game\ag\layer\weapon\mine\MineLayerFactory())->jinit_MineLayerFactory_1($viewPositionFactoryInterface), 20);
    }
    public static function getInstance_0(): dynamic {
        return self::$WEAPON_LAYER_CIRCULAR_STATIC_POOL;
    }
}

<<__DynamicallyCallable>>
function jclinit_MineLayerCircularStaticPool(): void {
    \org\allbinary\game\ag\layer\weapon\mine\MineLayerCircularStaticPool::jclinit();
}

