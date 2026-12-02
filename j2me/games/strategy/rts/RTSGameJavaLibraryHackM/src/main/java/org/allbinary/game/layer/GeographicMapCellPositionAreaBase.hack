// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class GeographicMapCellPositionAreaBase extends \java\lang\Object_ implements \org\allbinary\game\layer\GeographicMapCellPositionAreaInterface {
    public static bool $jci_GeographicMapCellPositionAreaBase = false;
    public static dynamic $NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = null;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellPositionAreaBase) {
            return;
        }
        self::$jci_GeographicMapCellPositionAreaBase = true;
        self::$NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE = (new \org\allbinary\game\layer\GeographicMapCellPositionAreaBase())->jinit_GeographicMapCellPositionAreaBase_0();
    }

    public function initFields_GeographicMapCellPositionAreaBase(): this {
        return $this;
    }

    public function jinit_GeographicMapCellPositionAreaBase_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeographicMapCellPositionAreaBase();
        return $this;
    }
    public function getNextSurroundingGeographicMapCellPosition_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getOccupyingGeographicMapCellPositionList_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getSurroundingGeographicMapCellPositionList_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function update_1(dynamic $geographicMapInterface): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellPositionAreaBase(): void {
    \org\allbinary\game\layer\GeographicMapCellPositionAreaBase::jclinit();
}

