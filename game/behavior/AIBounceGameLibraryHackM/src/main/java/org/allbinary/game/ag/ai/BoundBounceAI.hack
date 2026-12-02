// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class BoundBounceAI extends \org\allbinary\game\ai\BasicAI {
    public int $currentRelativeAngle = 0;
    public dynamic $layerBounds = null;
    public dynamic $boundsVisitorInterface = null;
    public static bool $jci_BoundBounceAI = false;

    public static function jclinit(): void {
        if (self::$jci_BoundBounceAI) {
            return;
        }
        self::$jci_BoundBounceAI = true;
    }

    public function initFields_BoundBounceAI(): this {
        $this->currentRelativeAngle = 0;
        return $this;
    }
    public function jinit_BoundBounceAI_4(dynamic $ownerLayerInterface, dynamic $gameInput, dynamic $layerBounds, dynamic $boundsVisitorInterface): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_BoundBounceAI();
        $this->layerBounds = $layerBounds;
        $this->boundsVisitorInterface = $boundsVisitorInterface;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $rectange = $this->layerBounds->getRectangleP_0();
        $graphics->drawRect_4($rectange->getPoint_0()->getX_0(), $rectange->getPoint_0()->getY_0(), $rectange->getWidth_0(), $rectange->getHeight_0());
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        $this->layerBounds->visit_1($this->boundsVisitorInterface);
    }
}

<<__DynamicallyCallable>>
function jclinit_BoundBounceAI(): void {
    \org\allbinary\game\ag\ai\BoundBounceAI::jclinit();
}

