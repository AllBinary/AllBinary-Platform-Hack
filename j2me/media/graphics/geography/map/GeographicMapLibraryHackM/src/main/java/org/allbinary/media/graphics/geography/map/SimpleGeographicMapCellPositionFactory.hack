// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class SimpleGeographicMapCellPositionFactory extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\map\GeographicMapCellPositionFactoryInterface {
    public static bool $jci_SimpleGeographicMapCellPositionFactory = false;
    public static dynamic $NULL_GEOGRAPHIC_MAP_CELL_POSITION = null;

    public static function jclinit(): void {
        if (self::$jci_SimpleGeographicMapCellPositionFactory) {
            return;
        }
        self::$jci_SimpleGeographicMapCellPositionFactory = true;
        self::$NULL_GEOGRAPHIC_MAP_CELL_POSITION = (new \org\allbinary\media\graphics\geography\map\GeographicMapCellPosition())->jinit_GeographicMapCellPosition_6(-1, -1, -1, -1, -1, -1);
    }

    public function initFields_SimpleGeographicMapCellPositionFactory(): this {
        return $this;
    }

    public function jinit_SimpleGeographicMapCellPositionFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SimpleGeographicMapCellPositionFactory();
        return $this;
    }
    public function getInstance_7(dynamic $geographicMapInterface, int $i_column, int $i_row, int $columns, int $rows, int $width, int $height): dynamic {
        return (new \org\allbinary\media\graphics\geography\map\GeographicMapCellPosition())->jinit_GeographicMapCellPosition_6($i_column, $i_row, $columns, $rows, $width, $height);
    }
}

<<__DynamicallyCallable>>
function jclinit_SimpleGeographicMapCellPositionFactory(): void {
    \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::jclinit();
}

