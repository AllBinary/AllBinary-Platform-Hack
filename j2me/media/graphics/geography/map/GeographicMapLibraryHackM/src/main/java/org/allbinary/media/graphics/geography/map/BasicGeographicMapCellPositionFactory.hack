// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map;

class BasicGeographicMapCellPositionFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $geographicMapCellPositionArray = null;
    public dynamic $geographicMapInterface = null;
    public dynamic $geographicMapCellPositionFactoryInterface = null;
    public int $columns = 0;
    public int $rows = 0;
    public dynamic $tiledLayer = null;
    public static bool $jci_BasicGeographicMapCellPositionFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasicGeographicMapCellPositionFactory) {
            return;
        }
        self::$jci_BasicGeographicMapCellPositionFactory = true;
    }

    public function initFields_BasicGeographicMapCellPositionFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicGeographicMapCellPositionFactory_1(dynamic $geographicMapInterface): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGeographicMapCellPositionFactory();
        $this->geographicMapInterface = $geographicMapInterface;
        $this->geographicMapCellPositionFactoryInterface = $this->geographicMapInterface->getGeographicMapCellPositionFactoryInterface_0();
        $this->tiledLayer = $this->geographicMapInterface->getAllBinaryTiledLayer_0();
        $this->columns = $this->tiledLayer->getColumns_0();
        $this->rows = $this->tiledLayer->getRows_0();
        $this->geographicMapCellPositionArray = \JR::newArray2($this->rows, $this->columns, null);
        $this->init_0();
        return $this;
    }
    public function init_0(): void {
        $tiledLayer = $this->tiledLayer;
        $columns = $this->getColumns_0();
        $rows = $this->getRows_0();
        $width = $tiledLayer->getCellWidth_0();
        $height = $tiledLayer->getCellHeight_0();
        $column = 0;
        for (; ($column < $columns); $column = \JR::i32($column + 1)) {
            $row = 0;
            for (; ($row < $rows); $row = \JR::i32($row + 1)) {
                $this->createInstance_4($column, $row, $width, $height);
            }
        }
    }
    public function visit_1(dynamic $geographicMapCelPositionFactoryInitVisitorInterface): void {
        $tiledLayer = $this->tiledLayer;
        $columns = $this->getColumns_0();
        $rows = $this->getRows_0();
        try {
            $cellPosition = \JR::nul();
            $column = 0;
            for (; ($column < $columns); $column = \JR::i32($column + 1)) {
                $row = 0;
                for (; ($row < $rows); $row = \JR::i32($row + 1)) {
                    $cellPosition = $this->getAt_2($column, $row);
                    $geographicMapCelPositionFactoryInitVisitorInterface->visit_2($tiledLayer, $cellPosition);
                }
            }
        } catch (\Throwable $jxN70940) {
            $jcN70940 = \JR::caught($jxN70940);
            if (($jcN70940 is \java\lang\Exception)) {
                $e = $jcN70940;
            $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
            $this->logUtil->put_4((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($commonSeps->BRACKET_OPEN)->appendint_1($rows)->append_1($commonSeps->BRACKET_CLOSE)->append_1($commonSeps->BRACKET_OPEN)->appendint_1($columns)->append_1($commonSeps->BRACKET_CLOSE)->toString_0(), $this, 'visit', $e);
            throw \JR::t($e);
            } else {
                throw $jxN70940;
            }
        }
    }
    public function getAt_2(int $i_column, int $i_row): dynamic {
        return $this->geographicMapCellPositionArray->a[$i_row]->a[$i_column];
    }
    public function getInstance_1(dynamic $anotherMapGeographicMapCellPosition): dynamic {
        return $this->getAt_2($anotherMapGeographicMapCellPosition->getColumn_0(), $anotherMapGeographicMapCellPosition->getRow_0());
    }
    public function createInstance_4(int $i_column, int $i_row, int $width, int $height): dynamic {
        $cellPositionCanBeNull = $this->geographicMapCellPositionArray->a[$i_row]->a[$i_column];
        if (($cellPositionCanBeNull === null)) {
            $cellPositionCanBeNull = $this->geographicMapCellPositionFactoryInterface->getInstance_7($this->geographicMapInterface, $i_column, $i_row, $this->columns, $this->rows, $width, $height);
            $this->geographicMapCellPositionArray->a[$i_row]->a[$i_column] = $cellPositionCanBeNull;
        }
        return $cellPositionCanBeNull;
    }
    public function getColumns_0(): int {
        return $this->columns;
    }
    public function getRows_0(): int {
        return $this->rows;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGeographicMapCellPositionFactory(): void {
    \org\allbinary\media\graphics\geography\map\BasicGeographicMapCellPositionFactory::jclinit();
}

