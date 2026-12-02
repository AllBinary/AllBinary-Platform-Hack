// Generated Code Do Not Modify
namespace org\allbinary\game\layer\waypoint;

class WaypointSelectedLogHelper extends \org\allbinary\game\layer\waypoint\WaypointLogHelper {
    public dynamic $logUtil = null;
    public dynamic $commonSeps = null;
    public dynamic $stringUtil = null;
    public static bool $jci_WaypointSelectedLogHelper = false;
    public static dynamic $instanceC = null;

    public static function jclinit(): void {
        if (self::$jci_WaypointSelectedLogHelper) {
            return;
        }
        self::$jci_WaypointSelectedLogHelper = true;
        self::$instanceC = (new \org\allbinary\game\layer\waypoint\WaypointSelectedLogHelper())->jinit_WaypointSelectedLogHelper_0();
    }

    public function initFields_WaypointSelectedLogHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        return $this;
    }

    public function jinit_WaypointSelectedLogHelper_0(): this {
        $this->jinit_WaypointLogHelper_0();
        $this->initFields_WaypointSelectedLogHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instanceC;
    }
    public function onWaypointEvent_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $advancedRTSGameLayer): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($associatedAdvancedRTSGameLayer->getName_0());
        $stringBuffer->append_1(' onWaypointEvent: ');
        $stringBuffer->append_1($advancedRTSGameLayer->getName_0());
        if (($advancedRTSGameLayer->getParentLayer_0() !== null)) {
            $stringBuffer->append_1(' With Parent: ');
            $stringBuffer->append_1($advancedRTSGameLayer->getParentLayer_0()->getName_0());
        }
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'onWaypointEvent');
    }
    public function addWaypointFromBuilding_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $advancedRTSGameLayer): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($associatedAdvancedRTSGameLayer->getName_0());
        $stringBuffer->append_1(' Adding Waypoint: ');
        $stringBuffer->append_1($advancedRTSGameLayer->getName_0());
        if (($advancedRTSGameLayer->getParentLayer_0() !== null)) {
            $stringBuffer->append_1(' With Parent: ');
            $stringBuffer->append_1($advancedRTSGameLayer->getParentLayer_0()->getName_0());
        }
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'selected: onWaypointEvent');
    }
    public function addWaypointFromBuildingList_3(dynamic $associatedAdvancedRTSGameLayer, dynamic $advancedRTSGameLayer, dynamic $list): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($associatedAdvancedRTSGameLayer->getName_0());
        $stringBuffer->append_1(' Waypoints: ');
        $stringBuffer->append_1($this->stringUtil->toString_1($list));
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'selected: onWaypointEvent');
    }
    public function insertWaypoint_4(dynamic $associatedAdvancedRTSGameLayer, int $index, dynamic $rtsLayer, dynamic $waypointName): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($associatedAdvancedRTSGameLayer->getName_0());
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1($waypointName);
        $stringBuffer->append_1(' Insert: ');
        $stringBuffer->append_1($rtsLayer->getName_0());
        $stringBuffer->append_1(' for Waypoint: ');
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'selected: insertWaypoint');
    }
    public function insertWaypointList_5(dynamic $associatedAdvancedRTSGameLayer, int $index, dynamic $rtsLayer, dynamic $waypointName, dynamic $list): void {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($associatedAdvancedRTSGameLayer->getName_0());
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1($waypointName);
        $stringBuffer->append_1(' Insert: ');
        $stringBuffer->append_1($rtsLayer->getName_0());
        $stringBuffer->append_1(' Waypoints: ');
        $stringBuffer->append_1($this->stringUtil->toString_1($list));
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'selected: insertWaypoint');
    }
    public function setRandomGeographicMapCellHistoryList_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $pathsList): void {
        $size = $pathsList->size_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($associatedAdvancedRTSGameLayer->getName_0());
        $stringBuffer->append_1($this->commonSeps->SPACE);
        $stringBuffer->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START);
        $stringBuffer->appendint_1($size);
        $stringBuffer->append_1(' -> ');
        $stringBuffer->append_1($this->stringUtil->toString_1($pathsList));
        $this->logUtil->putF_3($stringBuffer->toString_0(), $this, 'selected: setRandomGeographicMapCellHistory');
    }
    public function moveAwayFromBuilding_1(dynamic $associatedAdvancedRTSGameLayer): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($associatedAdvancedRTSGameLayer->getName_0())->append_1(' Trying to move away from building')->toString_0(), $this, 'selected: moveAwayFromBuilding');
    }
    public function needToMove_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $unitWaypointBehavior): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($associatedAdvancedRTSGameLayer->getName_0())->append_1($unitWaypointBehavior->getMovementLogicAsString_0())->toString_0(), $this, 'needToMove');
    }
    public function setRandomGeographicMapCellHistory_1(dynamic $associatedAdvancedRTSGameLayer): void {
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($associatedAdvancedRTSGameLayer->getName_0())->append_1(' pathsList is null')->toString_0(), $this, 'setRandomGeographicMapCellHistory');
    }
    public function setCurrentPathGeographicMapCellPosition_3(dynamic $associatedAdvancedRTSGameLayer, dynamic $existingCurrentPathGeographicMapCellPosition, dynamic $currentPathGeographicMapCellPosition): void {
        if (($existingCurrentPathGeographicMapCellPosition === null)) {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($associatedAdvancedRTSGameLayer->getName_0())->append_1(' currentPathGeographicMapCellPosition: ')->append_1($this->stringUtil->toString_1($currentPathGeographicMapCellPosition))->toString_0(), $this, 'setCurrentPathGeographicMapCellPosition');
        }
    }
    public function setNextUnvisitedPathGeographicMapCellPosition_3(dynamic $associatedAdvancedRTSGameLayer, dynamic $existingNextUnvisitedPathGeographicMapCellPosition, dynamic $nextUnvisitedPathGeographicMapCellPosition): void {
        if (($existingNextUnvisitedPathGeographicMapCellPosition !== $nextUnvisitedPathGeographicMapCellPosition)) {
            $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($associatedAdvancedRTSGameLayer->getName_0())->append_1(' nextUnvisitedPathGeographicMapCellPosition: ')->append_1($this->stringUtil->toString_1($nextUnvisitedPathGeographicMapCellPosition))->toString_0(), $this, 'setNextUnvisitedPathGeographicMapCellPosition');
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WaypointSelectedLogHelper(): void {
    \org\allbinary\game\layer\waypoint\WaypointSelectedLogHelper::jclinit();
}

