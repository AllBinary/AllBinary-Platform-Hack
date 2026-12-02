// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack\drop;

class RaceTrackRandomDropCellPositionGenerator extends \org\allbinary\media\graphics\geography\map\racetrack\drop\RaceTrackDropCellPositionGenerator {
    public dynamic $myRandomFactory = null;
    public int $cellsPerRowOrColumn = 0;
    public int $totalCells = 0;
    public dynamic $rowArray = null;
    public dynamic $columnArray = null;
    public int $cellWidth = 0;
    public int $cellHeight = 0;
    public static bool $jci_RaceTrackRandomDropCellPositionGenerator = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackRandomDropCellPositionGenerator) {
            return;
        }
        self::$jci_RaceTrackRandomDropCellPositionGenerator = true;
        self::$SINGLETON = (new \org\allbinary\media\graphics\geography\map\racetrack\drop\RaceTrackRandomDropCellPositionGenerator())->jinit_RaceTrackRandomDropCellPositionGenerator_0();
    }

    public function initFields_RaceTrackRandomDropCellPositionGenerator(): this {
        $this->myRandomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        $this->cellsPerRowOrColumn = 3;
        $this->totalCells = \JR::i32($this->cellsPerRowOrColumn * $this->cellsPerRowOrColumn);
        $this->rowArray = \JR::arr(vec[0, 1, 2, 0, 1, 2, 0, 1, 2]);
        $this->columnArray = \JR::arr(vec[0, 0, 0, 1, 1, 1, 2, 2, 2]);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_RaceTrackRandomDropCellPositionGenerator_0(): this {
        $this->jinit_RaceTrackDropCellPositionGenerator_0();
        $this->initFields_RaceTrackRandomDropCellPositionGenerator();
        return $this;
    }
    public function update_2(dynamic $allBinaryGameLayerManager, dynamic $geographicMapInterface): void {
        parent::update_2($allBinaryGameLayerManager, $geographicMapInterface);
        $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $this->cellWidth = \JR::idiv($tiledLayer->getCellWidth_0(), $this->cellsPerRowOrColumn);
        $this->cellHeight = \JR::idiv($tiledLayer->getCellHeight_0(), $this->cellsPerRowOrColumn);
    }
    public function drop_2(dynamic $allBinaryLayerManager, int $index): void {
        $geographicMapCellPosition = $this->list->get_1($index);
        $point = $geographicMapCellPosition->getPoint_0();
        $randomCell = $this->myRandomFactory->getAbsoluteNextInt_1($this->totalCells);
        $row = $this->rowArray->a[$randomCell];
        $column = $this->columnArray->a[$randomCell];
        $x = \JR::i32($point->getX_0() + (\JR::i32($row * $this->cellWidth)));
        $y = \JR::i32($point->getY_0() + (\JR::i32($column * $this->cellHeight)));
        $pickedUpLayerInterfaceFactory = \org\allbinary\game\layer\drop\DropLayerFactory::getInstance_0()->getRandomInstance_0();
        $tiledLayer = $this->raceTrackGeographicMap->getAllBinaryTiledLayer_0();
        $pickupLayer = \org\allbinary\game\layer\pickup\PickupLayerCircularStaticPool::getInstance_0()->getInstanceXYZ_4($pickedUpLayerInterfaceFactory, $x, $y, \JR::i32($tiledLayer->getZP_0() + 3));
        $pickupLayer->setTiledLayer_1($tiledLayer);
        $allBinaryLayerManager->append_1($pickupLayer);
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackRandomDropCellPositionGenerator(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\drop\RaceTrackRandomDropCellPositionGenerator::jclinit();
}

