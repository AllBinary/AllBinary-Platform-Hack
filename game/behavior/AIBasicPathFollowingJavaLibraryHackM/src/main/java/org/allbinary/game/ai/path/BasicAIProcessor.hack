// Generated Code Do Not Modify
namespace org\allbinary\game\ai\path;

class BasicAIProcessor extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $geographicMapCellHistory = null;
    public dynamic $geographicMapCellPositionBasicArrayList = null;
    public dynamic $geographicMapCellPathHistoryInfo = null;
    public dynamic $basicAI = null;
    public dynamic $geographicMapDirectionUtil = null;
    public static bool $jci_BasicAIProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_BasicAIProcessor) {
            return;
        }
        self::$jci_BasicAIProcessor = true;
    }

    public function initFields_BasicAIProcessor(): this {
        $this->geographicMapDirectionUtil = \org\allbinary\media\graphics\geography\map\GeographicMapDirectionUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicAIProcessor_6(dynamic $name, dynamic $geographicMapCellHistory, dynamic $geographicMapCellPathHistoryInfo, dynamic $chosenPathList, dynamic $angleInfo, int $seed): this {
        $this->jinit_Object_0();
        $this->initFields_BasicAIProcessor();
        $this->name = $name;
        $this->geographicMapCellHistory = $geographicMapCellHistory;
        $this->geographicMapCellPositionBasicArrayList = $chosenPathList;
        $this->geographicMapCellPathHistoryInfo = $geographicMapCellPathHistoryInfo;
        $this->setName_1($name);
        $this->setNewPath_2($geographicMapCellHistory, $chosenPathList);
        $this->basicAI = (new \org\allbinary\game\ai\path\BasicDirectionAIHelper())->jinit_BasicDirectionAIHelper_2($this->getName_0(), $angleInfo);
        return $this;
    }
    public function setNewPath_2(dynamic $geographicMapCellHistory, dynamic $chosenPathList): void {
        $this->setGeographicMapCellHistory_1($geographicMapCellHistory);
        $this->geographicMapCellPositionBasicArrayList = $chosenPathList;
        $this->init_0();
    }
    public function init_0(): void {
        $this->geographicMapCellPathHistoryInfo = (new \org\allbinary\media\graphics\geography\pathfinding\GeographicMapCellPathHistoryInfo())->jinit_GeographicMapCellPathHistoryInfo_0();
        $this->geographicMapCellPathHistoryInfo->setPreviousOnPathGeographicMapCellPosition_1($this->geographicMapCellPositionBasicArrayList->get_1(\JR::i32($this->geographicMapCellPositionBasicArrayList->size_0() - 1)));
        $this->geographicMapCellPathHistoryInfo->setNextOnPathGeographicMapCellPosition_1($this->geographicMapCellPositionBasicArrayList->get_1(\JR::i32($this->geographicMapCellPositionBasicArrayList->size_0() - 1)));
        $this->update_0();
    }
    public function goTowardNextChosenOnPathPosition_1(dynamic $currentGeographicMapCellPosition): int {
        $keyDirection = -1;
        $goToGeographicMapCellPosition = $this->geographicMapCellPathHistoryInfo->getNextChosenOnPathGeographicMapCellPosition_0();
        $geographicMapDirectionData = $this->geographicMapDirectionUtil->getDirectionFromCellPositionToAdjacentCellPosition_2($currentGeographicMapCellPosition, $goToGeographicMapCellPosition);
        if ((\JR::same($geographicMapDirectionData, \org\allbinary\direction\DirectionFactory::getInstance_0()->NOT_BORDERED_WITH))) {
            $geographicMapDirectionData = $this->geographicMapDirectionUtil->getDirectionFromCellPositionToCellPosition_2($currentGeographicMapCellPosition, $goToGeographicMapCellPosition);
        }
        $keyDirection = $this->basicAI->getAIKeyPressedFromDirection_1($geographicMapDirectionData);
        return $keyDirection;
    }
    public function update_0(): void {
        $this->geographicMapCellPathHistoryInfo->setNextUnvisitedOnPathGeographicMapCellPosition_1($this->getGeographicMapCellHistory_0()->getFirstUnvisited_0());
        $this->geographicMapCellPathHistoryInfo->setNextChosenOnPathGeographicMapCellPosition_1($this->geographicMapCellPathHistoryInfo->getNextUnvisitedOnPathGeographicMapCellPosition_0());
    }
    public function processAI_2(dynamic $myManager, dynamic $currentGeographicMapCellPosition): int {
        $keyDirection = -1;
        if ($this->geographicMapCellPositionBasicArrayList->contains_1($currentGeographicMapCellPosition)) {
            $this->update_0();
            $keyDirection = $this->goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition);
            $this->geographicMapCellPathHistoryInfo->setPreviousOnPathGeographicMapCellPosition_1($currentGeographicMapCellPosition);
        } else {
            $keyDirection = $this->goTowardNextChosenOnPathPosition_1($currentGeographicMapCellPosition);
        }
        return $keyDirection;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function getGeographicMapCellPathHistoryInfo_0(): dynamic {
        return $this->geographicMapCellPathHistoryInfo;
    }
    public function setGeographicMapCellPathHistoryInfo_1(dynamic $geographicMapCellPathHistoryInfo): void {
        $this->geographicMapCellPathHistoryInfo = $geographicMapCellPathHistoryInfo;
    }
    public function getGeographicMapCellHistory_0(): dynamic {
        return $this->geographicMapCellHistory;
    }
    public function setGeographicMapCellHistory_1(dynamic $geographicMapCellHistory): void {
        $this->geographicMapCellHistory = $geographicMapCellHistory;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicAIProcessor(): void {
    \org\allbinary\game\ai\path\BasicAIProcessor::jclinit();
}

