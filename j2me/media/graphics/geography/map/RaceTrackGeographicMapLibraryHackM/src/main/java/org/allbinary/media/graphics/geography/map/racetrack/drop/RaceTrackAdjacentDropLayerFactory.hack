// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack\drop;

class RaceTrackAdjacentDropLayerFactory extends \java\lang\Object_ {
    public dynamic $list = null;
    public dynamic $basicArrayListUtil = null;
    public static bool $jci_RaceTrackAdjacentDropLayerFactory = false;
    public static dynamic $DROP_LAYER_FACTORY = null;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackAdjacentDropLayerFactory) {
            return;
        }
        self::$jci_RaceTrackAdjacentDropLayerFactory = true;
        self::$DROP_LAYER_FACTORY = (new \org\allbinary\media\graphics\geography\map\racetrack\drop\RaceTrackAdjacentDropLayerFactory())->jinit_RaceTrackAdjacentDropLayerFactory_0();
    }

    public function initFields_RaceTrackAdjacentDropLayerFactory(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->basicArrayListUtil = \org\allbinary\util\BasicArrayListUtil::getInstance_0();
        return $this;
    }
    public function jinit_RaceTrackAdjacentDropLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RaceTrackAdjacentDropLayerFactory();
        return $this;
    }
    public function clear_0(): void {
        $this->list->clear_0();
    }
    public static function getInstance_0(): dynamic {
        return self::$DROP_LAYER_FACTORY;
    }
    public function getSize_0(): int {
        return $this->list->size_0();
    }
    public function getRandomInstance_0(): dynamic {
        return $this->basicArrayListUtil->getRandom_1($this->list);
    }
    public function add_1(dynamic $layerInterfaceFactoryInterface): void {
        $this->list->add_1($layerInterfaceFactoryInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackAdjacentDropLayerFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\drop\RaceTrackAdjacentDropLayerFactory::jclinit();
}

