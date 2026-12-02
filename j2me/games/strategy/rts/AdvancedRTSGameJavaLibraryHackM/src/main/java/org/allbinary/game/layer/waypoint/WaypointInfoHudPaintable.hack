// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class WaypointInfoHudPaintable extends \org\allbinary\game\layer\SelectionHudPaintable {
    public dynamic $keyvalueDrawString = null;
    public dynamic $rtsLayerP = null;
    public int $textLine2Y = 0;
    public static bool $jci_WaypointInfoHudPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_WaypointInfoHudPaintable) {
            return;
        }
        self::$jci_WaypointInfoHudPaintable = true;
    }

    public function initFields_WaypointInfoHudPaintable(): this {
        $this->rtsLayerP = \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER;
        return $this;
    }
    public function jinit_WaypointInfoHudPaintable_0(): this {
        $this->jinit_SelectionHudPaintable_0();
        $this->initFields_WaypointInfoHudPaintable();
        $this->keyvalueDrawString = (new \org\allbinary\graphics\draw\KeyValueDrawString())->jinit_KeyValueDrawString_2('Owner: ', $this->textX);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        parent::updateMeasurement_1($graphics);
        $font = $graphics->getFont_0();
        $this->textLine2Y = (\JR::arith('PLUS', $this->y, $font->getHeight_0()));
    }
    public function updateSelectionInfo_0(): void {
        $rtsLayer = $this->rtsLayerP;
        $this->setName_1($rtsLayer->getName_0());
        $this->setAnimationInterface_1($rtsLayer->getVerticleBuildAnimationInterface_0());
        $this->keyvalueDrawString->update_1($rtsLayer->getParentLayer_0()->getName_0());
    }
    public function setRtsLayer_1(dynamic $rtsLayer): void {
        $this->rtsLayerP = $rtsLayer;
    }
    public function getRtsLayer_0(): dynamic {
        return $this->rtsLayerP;
    }
    public function paint_1(dynamic $graphics): void {
        parent::paint_1($graphics);
        $this->keyvalueDrawString->paint_2($graphics, $this->textLine2Y);
        $this->getAnimationInterface_0()->paintXY_3($graphics, $this->imageX, $this->y);
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointInfoHudPaintable(): void {
    \org\allbinary\game\layer\waypoint\WaypointInfoHudPaintable::jclinit();
}

