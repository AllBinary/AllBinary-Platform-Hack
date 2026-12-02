// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class RaceTrackStartPointUtil extends \java\lang\Object_ {
    public static bool $jci_RaceTrackStartPointUtil = false;

    public static function jclinit(): void {
        if (self::$jci_RaceTrackStartPointUtil) {
            return;
        }
        self::$jci_RaceTrackStartPointUtil = true;
    }

    public function initFields_RaceTrackStartPointUtil(): this {
        return $this;
    }

    public function jinit_RaceTrackStartPointUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RaceTrackStartPointUtil();
        return $this;
    }
    public static function get_3(dynamic $geographicMapInterface, dynamic $pathFindingInfo, int $index): dynamic {
        $list = $pathFindingInfo->getStartPathFindingNodeList_0();
        $startPathFindingNode = $list->get_1($index);
        $geographicMapCellPosition = $startPathFindingNode->geographicMapCellPosition;
        $point = $geographicMapCellPosition->getPoint_0();
        return \org\allbinary\graphics\PointFactory::getInstance_0()->createXY_2($point->getX_0(), \JR::i32($point->getY_0() + $geographicMapInterface->getAllBinaryTiledLayer_0()->getHalfCellHeight_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_RaceTrackStartPointUtil(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackStartPointUtil::jclinit();
}

