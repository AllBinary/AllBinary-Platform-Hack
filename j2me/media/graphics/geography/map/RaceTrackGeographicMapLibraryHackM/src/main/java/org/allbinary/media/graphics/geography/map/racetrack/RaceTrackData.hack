// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackData extends \java\lang\Object_ {
    public dynamic $tileSetImage = null;
    public dynamic $miniTileSetImage = null;
    public int $cellWidth = 0;
    public int $cellHeight = 0;
    public int $miniCellWidth = 0;
    public int $miniCellHeight = 0;
    public dynamic $mapArray = null;
    public dynamic $cellTypeIdToGeographicMapCellTypeArray = null;
    public dynamic $NO_OVER_PASSES_ARRAY = null;
    public dynamic $overPassGeographicMapCellPositionArray = null;
    public dynamic $id = null;
    public static bool $jci_RaceTrackData = false;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackData) {
            return;
        }
        self::$jci_RaceTrackData = true;
    }

    public function initFields_RaceTrackData(): this {
        $this->tileSetImage = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        $this->miniTileSetImage = \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
        $this->cellWidth = 0;
        $this->cellHeight = 0;
        $this->miniCellWidth = 0;
        $this->miniCellHeight = 0;
        $this->mapArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY;
        $this->cellTypeIdToGeographicMapCellTypeArray = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY;
        $this->NO_OVER_PASSES_ARRAY = \JR::newArray(0, null);
        $this->overPassGeographicMapCellPositionArray = $this->NO_OVER_PASSES_ARRAY;
        return $this;
    }
    public function jinit_RaceTrackData_7(dynamic $id, int $cellWidth, int $cellHeight, int $miniCellWidth, int $miniCellHeight, dynamic $cellTypeIdToGeographicMapCellTypeArray, dynamic $mapArray): this {
        $this->jinit_Object_0();
        $this->initFields_RaceTrackData();
        $this->id = $id;
        $this->cellWidth = $cellWidth;
        $this->cellHeight = $cellHeight;
        $this->miniCellWidth = $miniCellWidth;
        $this->miniCellHeight = $miniCellHeight;
        $this->mapArray = $mapArray;
        $this->cellTypeIdToGeographicMapCellTypeArray = $cellTypeIdToGeographicMapCellTypeArray;
        return $this;
    }
    public function setMapArray_1(dynamic $mapArray): void {
        $this->mapArray = $mapArray;
    }
    public function getMapArray_0(): dynamic {
        return $this->mapArray;
    }
    public function setCellTypeIdToGeographicMapCellTypeArray_1(dynamic $cellTypeIdToGeographicMapCellTypeArray): void {
        $this->cellTypeIdToGeographicMapCellTypeArray = $cellTypeIdToGeographicMapCellTypeArray;
    }
    public function getCellTypeIdToGeographicMapCellTypeArray_0(): dynamic {
        return $this->cellTypeIdToGeographicMapCellTypeArray;
    }
    public function setCellWidth_1(int $cellWidth): void {
        $this->cellWidth = $cellWidth;
    }
    public function getCellWidth_0(): int {
        return $this->cellWidth;
    }
    public function setCellHeight_1(int $cellHeight): void {
        $this->cellHeight = $cellHeight;
    }
    public function getCellHeight_0(): int {
        return $this->cellHeight;
    }
    public function getOverPassGeographicMapCellPositionArray_0(): dynamic {
        return $this->overPassGeographicMapCellPositionArray;
    }
    public function setOverPassGeographicMapCellPositionArray_1(dynamic $overPassGeographicMapCellPositionArray): void {
        $this->overPassGeographicMapCellPositionArray = $overPassGeographicMapCellPositionArray;
    }
    public function getTileSetImage_0(): dynamic {
        return $this->tileSetImage;
    }
    public function setTileSetImage_1(dynamic $tileSetImage): void {
        $this->tileSetImage = $tileSetImage;
    }
    public function getMiniTileSetImage_0(): dynamic {
        return $this->miniTileSetImage;
    }
    public function setMiniTileSetImage_1(dynamic $miniTileSetImage): void {
        $this->miniTileSetImage = $miniTileSetImage;
    }
    public function getMiniCellWidth_0(): int {
        return $this->miniCellWidth;
    }
    public function setMiniCellWidth_1(int $miniCellWidth): void {
        $this->miniCellWidth = $miniCellWidth;
    }
    public function getMiniCellHeight_0(): int {
        return $this->miniCellHeight;
    }
    public function setMiniCellHeight_1(int $miniCellHeight): void {
        $this->miniCellHeight = $miniCellHeight;
    }
    public function setId_1(dynamic $id): void {
        $this->id = $id;
    }
    public function getId_0(): dynamic {
        return $this->id;
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackData(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackData::jclinit();
}

