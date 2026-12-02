// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack\drop;

class RaceTrackDropCellPositionGenerator extends \org\allbinary\media\graphics\geography\map\drop\BaseDropCellPositionGenerator {
    public dynamic $list = null;
    public dynamic $timeDelayHelper = null;
    public int $STRAIGHTAWAY = 0;
    public dynamic $raceTrackGeographicMap = null;
    public dynamic $raceTrackGeographicMapCellTypeFactory = null;
    public dynamic $basicArrayListUtil = null;
    public static bool $jci_RaceTrackDropCellPositionGenerator = false;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackDropCellPositionGenerator) {
            return;
        }
        self::$jci_RaceTrackDropCellPositionGenerator = true;
    }

    public function initFields_RaceTrackDropCellPositionGenerator(): this {
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->STRAIGHTAWAY = 4;
        $this->raceTrackGeographicMap = \org\allbinary\media\graphics\geography\map\racetrack\NullRaceTrackGeographicMap::$NULL_RACE_TRACK_GEOGRAPHIC_MAP;
        $this->raceTrackGeographicMapCellTypeFactory = \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory::getInstance_0();
        $this->basicArrayListUtil = \org\allbinary\util\BasicArrayListUtil::getInstance_0();
        return $this;
    }
    public function jinit_RaceTrackDropCellPositionGenerator_0(): this {
        $this->jinit_BaseDropCellPositionGenerator_0();
        $this->initFields_RaceTrackDropCellPositionGenerator();
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(10000);
        return $this;
    }
    public function init_0(): void {
        $this->list->clear_0();
    }
    public function isDropAllowedAt_1(dynamic $geographicMapCellPosition): bool {
        $raceTrackGeographicMapCellType = $this->raceTrackGeographicMap->getCellTypeAt_1($geographicMapCellPosition);
        $raceTrackGeographicMapCellTypeFactory = $this->raceTrackGeographicMapCellTypeFactory;
        if (((\JR::same($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory->HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) || (\JR::same($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory->VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))) {
            return true;
        }
        return false;
    }
    public function update_2(dynamic $allBinaryGameLayerManager, dynamic $geographicMapInterface): void {
        $this->init_0();
        $baseRaceTrackGeographicMap = $geographicMapInterface;
        $this->raceTrackGeographicMap = $baseRaceTrackGeographicMap;
        $this->raceTrackGeographicMapCellTypeFactory = $baseRaceTrackGeographicMap->getGeographicMapCellTypeFactory_0();
        $roadGeographicMapCellHistory = \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance_0();
        $trackedList = $roadGeographicMapCellHistory->getTracked_0();
        $geographicMapCellPosition = \JR::nul();
        $lastIndex = \JR::i32($trackedList->size_0() - 1);
        $total = 0;
        $ahead = 0;
        $index = $lastIndex;
        for (; ($index > 0); $index = \JR::i32($index - 1)) {
            $geographicMapCellPosition = $trackedList->get_1($index);
            $total = 0;
            $ahead = $index;
            while ($this->isDropAllowedAt_1($trackedList->get_1($ahead))) {
                $total = \JR::i32($total + 1);
                if (($total > $this->STRAIGHTAWAY)) {
                    $this->list->add_1($geographicMapCellPosition);
                    break;
                }
                $ahead = \JR::i32($ahead + 1);
                if (($ahead > $lastIndex)) {
                    break;
                }
            }
        }
        $size = $this->list->size_0();
        $index = \JR::i32($size - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->drop_2($allBinaryGameLayerManager, $index);
        }
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
        if ($this->timeDelayHelper->isTime_1(\org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0()->startTime)) {
            $index = $this->basicArrayListUtil->getRandomIndex_1($this->list);
            $this->drop_2($allBinaryLayerManager, $index);
        }
    }
    public function drop_2(dynamic $allBinaryLayerManager, int $index): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(\org\allbinary\string\CommonStrings::getInstance_0()->NOT_IMPLEMENTED));
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackDropCellPositionGenerator(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\drop\RaceTrackDropCellPositionGenerator::jclinit();
}

