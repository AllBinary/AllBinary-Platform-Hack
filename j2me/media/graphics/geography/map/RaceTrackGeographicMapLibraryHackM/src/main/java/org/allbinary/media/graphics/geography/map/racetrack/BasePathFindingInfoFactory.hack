// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\map\racetrack;

class BasePathFindingInfoFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_BasePathFindingInfoFactory = false;

    public static function jclinit(): void {
        if (self::$jci_BasePathFindingInfoFactory) {
            return;
        }
        self::$jci_BasePathFindingInfoFactory = true;
    }

    public function initFields_BasePathFindingInfoFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_BasePathFindingInfoFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasePathFindingInfoFactory();
        return $this;
    }
    public function init_3(dynamic $geographicMapInterface, dynamic $pathFindingInfo, dynamic $mapArray): void {
        
        $geographicMapInterface->getGeographicMapCellPositionFactory_0()->visit_1((new \org\allbinary\media\graphics\geography\map\racetrack\BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor())->jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4($this, $geographicMapInterface, $pathFindingInfo, $mapArray));
    }
    public function addStartPathFindingNode_2(dynamic $pathFindingInfo, dynamic $startGeographicMapCellPosition): void {
        $pathFindingInfo->addStartPathFindingNode_1((new \org\allbinary\media\graphics\geography\pathfinding\PathFindingNode())->jinit_PathFindingNode_2(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT, $startGeographicMapCellPosition));
    }
    public function addEndPathFindingNode_2(dynamic $pathFindingInfo, dynamic $endGeographicMapCellPosition): void {
        $pathFindingInfo->addEndPathFindingNode_1((new \org\allbinary\media\graphics\geography\pathfinding\PathFindingNode())->jinit_PathFindingNode_2(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT, $endGeographicMapCellPosition));
    }
    public function getInstancePathFindingInfo_2(dynamic $geographicMapInterface, dynamic $graphArray): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

class BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor extends \java\lang\Object_ implements \org\allbinary\media\graphics\geography\map\GeographicMapCellPositionFactoryInitVisitorInterface {
    public int $startLineId = 0;
    public int $finishLineId = 0;
    public dynamic $pathFindingInfoFactory = null;
    public dynamic $geographicMapInterface = null;
    public dynamic $pathFindingInfo = null;
    public dynamic $mapArray = null;
    public static bool $jci_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor) {
            return;
        }
        self::$jci_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor = true;
    }

    public function initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor(): this {
        return $this;
    }
            public function jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor_4(dynamic $pathFindingInfoFactory, dynamic $geographicMapInterface, dynamic $pathFindingInfo, dynamic $mapArray): this {
                $this->jinit_Object_0();
                $this->initFields_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor();
                $this->pathFindingInfoFactory = $pathFindingInfoFactory;
                $this->geographicMapInterface = $geographicMapInterface;
                $this->pathFindingInfo = $pathFindingInfo;
                $this->mapArray = $mapArray;
                $raceTrackGeographicMapCellTypeFactory = $geographicMapInterface->getGeographicMapCellTypeFactory_0();
                $this->startLineId = $raceTrackGeographicMapCellTypeFactory->getStartType_0();
                $this->finishLineId = $raceTrackGeographicMapCellTypeFactory->getEndType_0();
                return $this;
            }
            public function visit_2(dynamic $tiledLayer, dynamic $cellPosition): void {
                $row = $cellPosition->getRow_0();
                $column = $cellPosition->getColumn_0();
                try {
                    $cellTypeId = $this->mapArray->a[$row]->a[$column];
                    $geographicCellType = $this->geographicMapInterface->getCellTypeFromMapCellTypeInt_1($cellTypeId);
                    if (($geographicCellType == $this->startLineId)) {
                        $this->pathFindingInfoFactory->addStartPathFindingNode_2($this->pathFindingInfo, $cellPosition);
                    }
                    if (($geographicCellType == $this->finishLineId)) {
                        if (($geographicCellType == $this->startLineId)) {
                            $this->pathFindingInfoFactory->addEndPathFindingNode_2($this->pathFindingInfo, $this->geographicMapInterface->getGeographicMapCellPositionFactoryInterface_0()->getInstance_7($this->geographicMapInterface, $cellPosition->getColumn_0(), $cellPosition->getRow_0(), $tiledLayer->getColumns_0(), $tiledLayer->getRows_0(), $tiledLayer->getCellWidth_0(), $tiledLayer->getCellHeight_0()));
                        } else {
                            $this->pathFindingInfoFactory->addEndPathFindingNode_2($this->pathFindingInfo, $cellPosition);
                        }
                    }
                    $raceTrackGeographicMapCellTypeFactory = $this->geographicMapInterface->getGeographicMapCellTypeFactory_0();
                    $geographicMapCellTypeFactory = \org\allbinary\media\graphics\geography\map\GeographicMapCellTypeFactory::getInstance_0();
                    if ($raceTrackGeographicMapCellTypeFactory->isPath_1($geographicMapCellTypeFactory->get_1($geographicCellType))) {
                        \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance_0()->track_1($cellPosition);
                    } else {
                    }
                } catch (\Throwable $jxN71389) {
                    $jcN71389 = \JR::caught($jxN71389);
                    if (($jcN71389 is \java\lang\Exception)) {
                        $e = $jcN71389;
                    $commonSeps = \org\allbinary\string\CommonSeps::getInstance_0();
                    $this->pathFindingInfoFactory->logUtil->put_4((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($commonSeps->BRACKET_OPEN)->appendint_1($row)->append_1($commonSeps->BRACKET_CLOSE)->append_1($commonSeps->BRACKET_OPEN)->appendint_1($column)->append_1('] in [')->appendint_1(\JR::alen($this->mapArray))->append_1($commonSeps->BRACKET_CLOSE)->append_1($commonSeps->BRACKET_OPEN)->appendint_1(\JR::alen($this->mapArray->a[0]))->append_1($commonSeps->BRACKET_CLOSE)->toString_0(), $this, 'visit', $e);
                    throw \JR::t($e);
                    } else {
                        throw $jxN71389;
                    }
                }
            }
}

<<__DynamicallyCallable>>
function jclinit_BasePathFindingInfoFactory(): void {
    \org\allbinary\media\graphics\geography\map\racetrack\BasePathFindingInfoFactory::jclinit();
    \org\allbinary\media\graphics\geography\map\racetrack\BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor::jclinit();
}

