// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview;

class GeographicMapTopViewLayerBehavior extends \org\allbinary\game\behavior\topview\TopViewGameLayerBehavior {
    public static bool $jci_GeographicMapTopViewLayerBehavior = false;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapTopViewLayerBehavior) {
            return;
        }
        self::$jci_GeographicMapTopViewLayerBehavior = true;
    }

    public function initFields_GeographicMapTopViewLayerBehavior(): this {
        return $this;
    }
    public function jinit_GeographicMapTopViewLayerBehavior_1(int $maxGravityActionIndex): this {
        $this->jinit_TopViewGameLayerBehavior_1($maxGravityActionIndex);
        $this->initFields_GeographicMapTopViewLayerBehavior();
        return $this;
    }
    public function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer, int $x, int $y): dynamic {
        return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    public function getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPosition, dynamic $velocityProperties, dynamic $layer): dynamic {
        return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    public function getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPositionList, dynamic $velocityProperties, dynamic $layer): dynamic {
        return \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
    }
    public function gravity_4(dynamic $velocityProperties, dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPosition): void {
    }
    public function left_4(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer): void {
    }
    public function move_6(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer, int $x, int $y): bool {
        return false;
    }
    public function moveAndLand_7(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $geographicMapCellPosition, dynamic $velocityProperties, dynamic $layer, int $x, int $y): void {
    }
    public function right_4(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray, dynamic $velocityProperties, dynamic $layer): void {
    }
    public function hasSolidBlock_2(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray): bool {
        $size = \JR::alen($geographicMapInterfaceArray);
        $basicTopViewGeographicMapCellTypeFactory = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray->a[$index]->getGeographicMapCellTypeFactory_0();
            if ($basicTopViewGeographicMapCellTypeFactory->BLOCK_CELL_TYPE->isType_1($geographicMapCellTypeArray->a[$index])) {
                return true;
            }
        }
        return false;
    }
    public function isOffMap_2(dynamic $geographicMapInterfaceArray, dynamic $geographicMapCellTypeArray): bool {
        $size = \JR::alen($geographicMapInterfaceArray);
        $basicTopViewGeographicMapCellTypeFactory = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $basicTopViewGeographicMapCellTypeFactory = $geographicMapInterfaceArray->a[$index]->getGeographicMapCellTypeFactory_0();
            if ($basicTopViewGeographicMapCellTypeFactory->OFF_MAP_CELL_TYPE->isType_1($geographicMapCellTypeArray->a[$index])) {
                return true;
            }
        }
        return false;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapTopViewLayerBehavior(): void {
    \org\allbinary\game\behavior\topview\GeographicMapTopViewLayerBehavior::jclinit();
}

