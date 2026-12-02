// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class CachingGeographicMapCellPositionFactory extends \org\allbinary\media\graphics\geography\map\BasicGeographicMapCellPositionFactory {
    public static bool $jci_CachingGeographicMapCellPositionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_CachingGeographicMapCellPositionFactory) {
            return;
        }
        self::$jci_CachingGeographicMapCellPositionFactory = true;
    }

    public function initFields_CachingGeographicMapCellPositionFactory(): this {
        return $this;
    }
    public function jinit_CachingGeographicMapCellPositionFactory_1(dynamic $geographicMapInterface): this {
        $this->jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface);
        $this->initFields_CachingGeographicMapCellPositionFactory();
        return $this;
    }
    public function createInstance_4(int $i_column, int $i_row, int $width, int $height): dynamic {
        $hashtable = \org\allbinary\media\graphics\geography\map\GeographicMapCellPositionFactory::getHashtable_0();
        $cellPositionKey = \org\allbinary\graphics\CellPosition::toStringColRow_2($i_column, $i_row);
        $cellPositionCanBeNull = $hashtable->get_1($cellPositionKey);
        if (($cellPositionCanBeNull === null)) {
            $cellPositionCanBeNull = $this->geographicMapCellPositionFactoryInterface->getInstance_7($this->geographicMapInterface, $i_column, $i_row, $this->getColumns_0(), $this->getRows_0(), $width, $height);
            $this->geographicMapCellPositionArray->a[$i_row]->a[$i_column] = $cellPositionCanBeNull;
            $hashtable->put_2($cellPositionKey, $cellPositionCanBeNull);
        }
        return $cellPositionCanBeNull;
    }
}

<<__DynamicallyCallable>>
function jclinit_CachingGeographicMapCellPositionFactory(): void {
    \org\allbinary\media\graphics\geography\map\CachingGeographicMapCellPositionFactory::jclinit();
}

