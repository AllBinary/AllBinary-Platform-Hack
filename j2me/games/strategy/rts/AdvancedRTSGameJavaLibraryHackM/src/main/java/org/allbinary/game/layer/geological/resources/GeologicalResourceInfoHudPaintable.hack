// Generated Code Do Not Modify
namespace org\allbinary\game\layer\geological\resources;

class GeologicalResourceInfoHudPaintable extends \org\allbinary\game\layer\waypoint\WaypointInfoHudPaintable {
    public dynamic $keyvalueDrawString = null;
    public int $fontHeight = 0;
    public static bool $jci_GeologicalResourceInfoHudPaintable = false;
    public static dynamic $RESOURCES = 'Resources: ';

    public static function jclinit(): void {
        if (self::$jci_GeologicalResourceInfoHudPaintable) {
            return;
        }
        self::$jci_GeologicalResourceInfoHudPaintable = true;
    }

    public function initFields_GeologicalResourceInfoHudPaintable(): this {
        $this->fontHeight = 0;
        return $this;
    }
    public function jinit_GeologicalResourceInfoHudPaintable_0(): this {
        $this->jinit_WaypointInfoHudPaintable_0();
        $this->initFields_GeologicalResourceInfoHudPaintable();
        $this->keyvalueDrawString = (new \org\allbinary\graphics\draw\KeyValueDrawCharArray())->jinit_KeyValueDrawCharArray_2(self::$RESOURCES, $this->textX);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        parent::updateMeasurement_1($graphics);
        $font = $graphics->getFont_0();
        $this->fontHeight = (\JR::i32(2 * $font->getHeight_0()));
    }
    public function updateSelectionInfo_0(): void {
        parent::updateSelectionInfo_0();
        $rtsLayer = $this->rtsLayerP;
        $list = $rtsLayer->geographicMapCellPositionAreaBase->getOccupyingGeographicMapCellPositionList_0();
        $total = 0;
        $index = $list->size_0();
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $geographicMapCellPosition = $list->get_1($index);
            $total = \JR::i32($total + $geographicMapCellPosition->getGeologicalResource_0()->getTotal_0());
        }
        $this->keyvalueDrawString->update_2($this->getPrimitiveLongUtil_0()->getCharArray_1($total), $this->getPrimitiveLongUtil_0()->getCurrentTotalDigits_0());
    }
    public function paint_1(dynamic $graphics): void {
        parent::paint_1($graphics);
        $this->keyvalueDrawString->paint_2($graphics, (\JR::arith('PLUS', $this->y, $this->fontHeight)));
    }
}

<<__DynamicallyCallable>>
function jclinit_GeologicalResourceInfoHudPaintable(): void {
    \org\allbinary\game\layer\geological\resources\GeologicalResourceInfoHudPaintable::jclinit();
}

