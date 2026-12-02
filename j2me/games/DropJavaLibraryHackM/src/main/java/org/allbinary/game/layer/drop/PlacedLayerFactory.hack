// Generated Code Do Not Modify
namespace org\allbinary\game\layer\drop;

class PlacedLayerFactory extends \java\lang\Object_ {
    public dynamic $list = null;
    public dynamic $basicArrayListUtil = null;
    public static bool $jci_PlacedLayerFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_PlacedLayerFactory) {
            return;
        }
        self::$jci_PlacedLayerFactory = true;
        self::$instance = (new \org\allbinary\game\layer\drop\PlacedLayerFactory())->jinit_PlacedLayerFactory_0();
    }

    public function initFields_PlacedLayerFactory(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->basicArrayListUtil = \org\allbinary\util\BasicArrayListUtil::getInstance_0();
        return $this;
    }
    public function jinit_PlacedLayerFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PlacedLayerFactory();
        return $this;
    }
    public function clear_0(): void {
        $this->list->clear_0();
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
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
function jclinit_PlacedLayerFactory(): void {
    \org\allbinary\game\layer\drop\PlacedLayerFactory::jclinit();
}

