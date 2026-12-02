// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class RTSGameLayerPositionFinder extends \java\lang\Object_ implements \org\allbinary\game\input\LayerPositionFinderInterface {
    public static bool $jci_RTSGameLayerPositionFinder = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RTSGameLayerPositionFinder) {
            return;
        }
        self::$jci_RTSGameLayerPositionFinder = true;
        self::$instance = (new \org\allbinary\game\input\RTSGameLayerPositionFinder())->jinit_RTSGameLayerPositionFinder_0();
    }

    public function initFields_RTSGameLayerPositionFinder(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_RTSGameLayerPositionFinder_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RTSGameLayerPositionFinder();
        return $this;
    }
    public function getLayerInterface_1(dynamic $geographicMapCellPosition): dynamic {
        return \org\allbinary\media\graphics\geography\map\drop\DropCellPositionHistory::getInstance_0()->getLayerInterface_1($geographicMapCellPosition);
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSGameLayerPositionFinder(): void {
    \org\allbinary\game\input\RTSGameLayerPositionFinder::jclinit();
}

