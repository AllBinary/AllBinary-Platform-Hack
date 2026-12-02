// Generated Code Do Not Modify
namespace org\allbinary\game\view;

class StaticTileLayerViewPositionFactory extends \java\lang\Object_ implements \org\allbinary\view\ViewPositionFactoryInterface {
    public static bool $jci_StaticTileLayerViewPositionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_StaticTileLayerViewPositionFactory) {
            return;
        }
        self::$jci_StaticTileLayerViewPositionFactory = true;
    }

    public function initFields_StaticTileLayerViewPositionFactory(): this {
        return $this;
    }

    public function jinit_StaticTileLayerViewPositionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StaticTileLayerViewPositionFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return (new \org\allbinary\game\view\StaticTileLayerIntoPositionViewPosition())->jinit_StaticTileLayerIntoPositionViewPosition_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_StaticTileLayerViewPositionFactory(): void {
    \org\allbinary\game\view\StaticTileLayerViewPositionFactory::jclinit();
}

