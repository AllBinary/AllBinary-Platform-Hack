// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class SimpleGeographicMap extends \java\lang\Object_ {
    public dynamic $commonStrings = null;
    public dynamic $id = null;
    public dynamic $name = null;
    public dynamic $cellTypeIdToGeographicMapCellType = null;
    public dynamic $tiledLayer = null;
    public dynamic $foregroundBasicColor = null;
    public dynamic $backgroundBasicColor = null;
    public dynamic $geographicMapCellTypeFactory = null;
    public static bool $jci_SimpleGeographicMap = false;

    public static function jclinit(): void {
        if (self::$jci_SimpleGeographicMap) {
            return;
        }
        self::$jci_SimpleGeographicMap = true;
    }

    public function initFields_SimpleGeographicMap(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->foregroundBasicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->NULL_COLOR;
        $this->backgroundBasicColor = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->NULL_COLOR;
        $this->geographicMapCellTypeFactory = \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory::getInstance_0();
        return $this;
    }
    public function jinit_SimpleGeographicMap_6(dynamic $id, dynamic $name, dynamic $cellTypeIdToGeographicMapCellType, dynamic $tiledLayer, dynamic $foregroundBasicColor, dynamic $backgroundBasicColor): this {
        $this->jinit_Object_0();
        $this->initFields_SimpleGeographicMap();
        $this->id = $id;
        $this->name = $name;
        $this->cellTypeIdToGeographicMapCellType = $cellTypeIdToGeographicMapCellType;
        $this->tiledLayer = $tiledLayer;
        $this->setBackgroundBasicColor_1($backgroundBasicColor);
        $this->setForegroundBasicColor_1($foregroundBasicColor);
        return $this;
    }
    public function getId_0(): dynamic {
        return $this->id;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function reset_0(): void {
    }
    public function getAllBinaryTiledLayer_0(): dynamic {
        return $this->tiledLayer;
    }
    public function getCellTypeAt_1(dynamic $cellPosition): dynamic {
        $i_column = $cellPosition->getColumn_0();
        $i_row = $cellPosition->getRow_0();
        $cellTypeId = $this->tiledLayer->getCell_2($i_column, $i_row);
        if (($cellTypeId < 0)) {
            $cellTypeId = $this->tiledLayer->getAnimatedTile_1($cellTypeId);
        }
        return $this->geographicMapCellTypeFactory->get_1($this->cellTypeIdToGeographicMapCellType->a[$cellTypeId]);
    }
    public function getCellTypeFromMapCellTypeInt_1(int $cellTypeId): int {
        return $this->cellTypeIdToGeographicMapCellType->a[$cellTypeId];
    }
    public function getForegroundBasicColor_0(): dynamic {
        return $this->foregroundBasicColor;
    }
    public function setForegroundBasicColor_1(dynamic $foregroundBasicColor): void {
        $this->foregroundBasicColor = $foregroundBasicColor;
    }
    public function getBackgroundBasicColor_0(): dynamic {
        return $this->backgroundBasicColor;
    }
    public function setBackgroundBasicColor_1(dynamic $backgroundBasicColor): void {
        $this->backgroundBasicColor = $backgroundBasicColor;
    }
}

<<__DynamicallyCallable>>
function jclinit_SimpleGeographicMap(): void {
    \org\allbinary\media\graphics\geography\map\SimpleGeographicMap::jclinit();
}

