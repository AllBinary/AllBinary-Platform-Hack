// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class GeographicMapCellPathHistoryInfo extends \java\lang\Object_ {
    public dynamic $previousGeographicMapCellPosition = null;
    public dynamic $previousOnPathGeographicMapCellPosition = null;
    public dynamic $nextUnvisitedOnPathGeographicMapCellPosition = null;
    public dynamic $nextOnPathGeographicMapCellPosition = null;
    public dynamic $nextChosenOnPathGeographicMapCellPosition = null;
    public static bool $jci_GeographicMapCellPathHistoryInfo = false;

    public static function jclinit(): void {
        if (self::$jci_GeographicMapCellPathHistoryInfo) {
            return;
        }
        self::$jci_GeographicMapCellPathHistoryInfo = true;
    }

    public function initFields_GeographicMapCellPathHistoryInfo(): this {
        $this->previousGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $this->previousOnPathGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $this->nextUnvisitedOnPathGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $this->nextOnPathGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        $this->nextChosenOnPathGeographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return $this;
    }

    public function jinit_GeographicMapCellPathHistoryInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GeographicMapCellPathHistoryInfo();
        return $this;
    }
    public function getPreviousGeographicMapCellPosition_0(): dynamic {
        return $this->previousGeographicMapCellPosition;
    }
    public function setPreviousGeographicMapCellPosition_1(dynamic $previousGeographicMapCellPosition): void {
        $this->previousGeographicMapCellPosition = $previousGeographicMapCellPosition;
    }
    public function getPreviousOnPathGeographicMapCellPosition_0(): dynamic {
        return $this->previousOnPathGeographicMapCellPosition;
    }
    public function setPreviousOnPathGeographicMapCellPosition_1(dynamic $previousOnPathGeographicMapCellPosition): void {
        $this->previousOnPathGeographicMapCellPosition = $previousOnPathGeographicMapCellPosition;
    }
    public function getNextUnvisitedOnPathGeographicMapCellPosition_0(): dynamic {
        return $this->nextUnvisitedOnPathGeographicMapCellPosition;
    }
    public function setNextUnvisitedOnPathGeographicMapCellPosition_1(dynamic $nextUnvisitedOnPathGeographicMapCellPosition): void {
        $this->nextUnvisitedOnPathGeographicMapCellPosition = $nextUnvisitedOnPathGeographicMapCellPosition;
    }
    public function getNextOnPathGeographicMapCellPosition_0(): dynamic {
        return $this->nextOnPathGeographicMapCellPosition;
    }
    public function setNextOnPathGeographicMapCellPosition_1(dynamic $nextOnPathGeographicMapCellPosition): void {
        $this->nextOnPathGeographicMapCellPosition = $nextOnPathGeographicMapCellPosition;
    }
    public function getNextChosenOnPathGeographicMapCellPosition_0(): dynamic {
        return $this->nextChosenOnPathGeographicMapCellPosition;
    }
    public function setNextChosenOnPathGeographicMapCellPosition_1(dynamic $nextChosenOnPathGeographicMapCellPosition): void {
        $this->nextChosenOnPathGeographicMapCellPosition = $nextChosenOnPathGeographicMapCellPosition;
    }
}

<<__DynamicallyCallable>>
function jclinit_GeographicMapCellPathHistoryInfo(): void {
    \org\allbinary\media\graphics\geography\pathfinding\GeographicMapCellPathHistoryInfo::jclinit();
}

