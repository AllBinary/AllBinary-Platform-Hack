// Generated Code Do Not Modify
namespace org\allbinary\bounds;

class TopULayerBounds extends \org\allbinary\bounds\LayerBounds {
    public static bool $jci_TopULayerBounds = false;

    public static function jclinit(): void {
        if (self::$jci_TopULayerBounds) {
            return;
        }
        self::$jci_TopULayerBounds = true;
    }

    public function initFields_TopULayerBounds(): this {
        return $this;
    }
    public function jinit_TopULayerBounds_1(dynamic $rectangle): this {
        $this->jinit_LayerBounds_1($rectangle);
        $this->initFields_TopULayerBounds();
        return $this;
    }
    public function visit_1(dynamic $boundsVisitorInterface): void {
        if (($boundsVisitorInterface->getX_0() > $this->rectangle->getMaxX_0())) {
            $boundsVisitorInterface->maxX_0();
        }
        if (($boundsVisitorInterface->getX_0() < $this->rectangle->getPoint_0()->getX_0())) {
            $boundsVisitorInterface->minX_0();
        }
        if (($boundsVisitorInterface->getY_0() < $this->rectangle->getPoint_0()->getY_0())) {
            $boundsVisitorInterface->minY_0();
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TopULayerBounds(): void {
    \org\allbinary\bounds\TopULayerBounds::jclinit();
}

