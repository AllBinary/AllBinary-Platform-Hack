// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\weapon\mine;

class MineLayerFactory extends \java\lang\Object_ implements \org\allbinary\layer\AllBinaryLayerFactoryInterface {
    public dynamic $viewPositionFactoryInterface = null;
    public static bool $jci_MineLayerFactory = false;

    public static function jclinit(): void {
        if (self::$jci_MineLayerFactory) {
            return;
        }
        self::$jci_MineLayerFactory = true;
    }

    public function initFields_MineLayerFactory(): this {
        return $this;
    }
    public function jinit_MineLayerFactory_1(dynamic $viewPositionFactoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_MineLayerFactory();
        $this->viewPositionFactoryInterface = $viewPositionFactoryInterface;
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\ag\layer\weapon\mine\MineLayer())->jinit_MineLayer_1($this->viewPositionFactoryInterface->getInstance_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_MineLayerFactory(): void {
    \org\allbinary\game\ag\layer\weapon\mine\MineLayerFactory::jclinit();
}

