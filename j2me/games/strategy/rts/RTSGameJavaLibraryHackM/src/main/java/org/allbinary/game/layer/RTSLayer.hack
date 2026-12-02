// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSLayer extends \org\allbinary\game\multiplayer\layer\MultiPlayerGameLayer implements \org\allbinary\game\tick\TickableInterface, \org\allbinary\game\input\GameInputInterface, \org\allbinary\game\input\GameKeyEventSourceInterface, \org\allbinary\game\layer\RTSInterface, \org\allbinary\game\layer\PathFindingLayerInterface {
    public bool $debug = false;
    public bool $showMoreCaptionStates = false;
    public dynamic $inputProcessorArray = null;
    public dynamic $rtsLayer2LogHelper = null;
    public dynamic $waypointLogHelperP = null;
    public dynamic $waypoint2LogHelperP = null;
    public dynamic $waypointRunnableLogHelperP = null;
    public dynamic $rtsFormInput = null;
    public dynamic $verticleBuildAnimationInterface = null;
    public dynamic $rangeAnimation = null;
    public dynamic $initRangeAnimation = null;
    public dynamic $sensorRangeAnimation = null;
    public dynamic $initSensorRangeAnimation = null;
    public dynamic $baseAnimationInterface = null;
    public dynamic $buildFrameTimeHelper = null;
    public dynamic $buildAnimationInterface = null;
    public dynamic $animationInterface = null;
    public dynamic $initAnimationInterface = null;
    public dynamic $indexedButShouldBeRotationAnimationInterface = null;
    public dynamic $emptyAnimationInterface = null;
    public dynamic $destroyAnimationInterface = null;
    public dynamic $fireTimeHelper = null;
    public dynamic $rootName = null;
    public dynamic $hashtable = null;
    public int $BUILD_VALUE = 0;
    public dynamic $geographicMapCellPositionAreaBase = null;
    public dynamic $healthInterface = null;
    public int $level = 0;
    public int $maxLevel = 0;
    public int $hackVerticleBuild = 0;
    public int $slightAngle = 0;
    public int $percentCompleteP = 0;
    public bool $destroyed = false;
    public bool $selected = false;
    public dynamic $rtsLayerUtil = null;
    public dynamic $layerDistanceUtil = null;
    public static bool $jci_RTSLayer = false;
    public static int $id = 0;
    public static int $MAIN_INDEX = 0;
    public static int $SECONDARY_INDEX = 1;

    public static function jclinit(): void {
        if (self::$jci_RTSLayer) {
            return;
        }
        self::$jci_RTSLayer = true;
    }

    public function initFields_RTSLayer(): this {
        $this->debug = true;
        $this->showMoreCaptionStates = $this->debug;
        $this->inputProcessorArray = \JR::newArray(\org\allbinary\game\input\InputFactory::getInstance_0()->MAX, null);
        $this->rtsLayer2LogHelper = \org\allbinary\game\layer\RTSLayer2LogHelper::getInstance_0();
        $this->waypointLogHelperP = \org\allbinary\game\layer\waypoint\WaypointLogHelper::getInstance_0();
        $this->waypoint2LogHelperP = \org\allbinary\game\layer\waypoint\Waypoint2LogHelper::getInstance_0();
        $this->waypointRunnableLogHelperP = \org\allbinary\game\layer\waypoint\WaypointRunnableLogHelper::getInstance_0();
        $this->buildFrameTimeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(50);
        $this->fireTimeHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(700);
        $this->hashtable = \org\allbinary\logic\StdUtil::getInstance_0()->createHashtable_0();
        $this->BUILD_VALUE = 63;
        $this->healthInterface = \org\allbinary\game\health\Health::$NULL_HEALTH;
        $this->level = 1;
        $this->maxLevel = 1;
        $this->hackVerticleBuild = $this->BUILD_VALUE;
        $this->slightAngle = 0;
        $this->destroyed = false;
        $this->selected = false;
        $this->rtsLayerUtil = \org\allbinary\game\layer\RTSLayerUtil::getInstance_0();
        $this->layerDistanceUtil = \org\allbinary\math\LayerDistanceUtil::getInstance_0();
        return $this;
    }
    public static function createSimulatedInstance_1(dynamic $remoteInfo): dynamic {
        $nullAnimationInterfaceFactoryInterface = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0();
        $nullIndexedAnimationInterfaceFactoryInterface = \org\allbinary\animation\NullIndexedAnimationFactory::getFactoryInstance_0();
        return (new \org\allbinary\game\layer\RTSLayer())->jinit_RTSLayer_16(\org\allbinary\game\multiplayer\layer\RemoteInfo::$REMOTE_INFO, \org\allbinary\game\identification\GroupFactory::getInstance_0()->NULL_GROUP_ARRAY, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\game\health\Health::$NULL_HEALTH, \org\allbinary\game\input\form\NullRTSFormInputFactory::getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, \org\allbinary\animation\NullIndexedAnimationFactory::getFactoryInstance_0(), \org\allbinary\graphics\RectangleFactory::$SINGLETON, 0, 0, (new \org\allbinary\game\view\TileLayerPositionIntoViewPosition())->jinit_TileLayerPositionIntoViewPosition_0());
    }
    public function jinit_RTSLayer_16(dynamic $remoteInfo, dynamic $groupInterface, dynamic $rootName, dynamic $name, dynamic $healthInterface, dynamic $rtsFormInput, dynamic $animationInterfaceFactoryInterface, dynamic $emptyAnimationInterfaceFactoryInterface, dynamic $baseAnimationInterfaceFactoryInterface, dynamic $buildAnimationInterfaceFactoryInterface, dynamic $verticleBuildAnimationInterfaceFactoryInterface, dynamic $proceduralAnimationInterfaceFactoryInterface, dynamic $rectangle, int $x, int $y, dynamic $viewPosition): this {
        $this->jinit_MultiPlayerGameLayer_5($remoteInfo, $groupInterface, $name, $rectangle, $viewPosition);
        $this->initFields_RTSLayer();
        $this->initInputProcessors_0();
        $this->rootName = $rootName;
        $this->healthInterface = $healthInterface;
        $this->rtsFormInput = $rtsFormInput;
        $this->setPosition_3($x, $y, $this->z);
        $this->verticleBuildAnimationInterface = $verticleBuildAnimationInterfaceFactoryInterface->getInstance_1(0);
        $this->buildAnimationInterface = $buildAnimationInterfaceFactoryInterface->getInstance_1(0);
        $this->baseAnimationInterface = $baseAnimationInterfaceFactoryInterface->getInstance_1(0);
        $this->emptyAnimationInterface = $emptyAnimationInterfaceFactoryInterface->getInstance_1(0);
        $this->indexedButShouldBeRotationAnimationInterface = $animationInterfaceFactoryInterface->getInstance_1(0);
        $this->initAnimationInterface = $this->indexedButShouldBeRotationAnimationInterface;
        $this->destroyAnimationInterface = $proceduralAnimationInterfaceFactoryInterface->getInstanceAnimation_1($this->indexedButShouldBeRotationAnimationInterface);
        $animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        $this->rangeAnimation = $animation;
        $this->initRangeAnimation = $animation;
        $this->sensorRangeAnimation = $animation;
        $this->initSensorRangeAnimation = $animation;
        $this->animationInterface = $this->initAnimationInterface;
        $this->geographicMapCellPositionAreaBase = (new \org\allbinary\game\layer\GeographicMapCellPositionArea())->jinit_GeographicMapCellPositionArea_1($this);
        return $this;
    }
    public function setAllBinaryGameLayerManager_1(dynamic $allBinaryGameLayerManager): void {
        parent::setAllBinaryGameLayerManager_1($allBinaryGameLayerManager);
        $geographicMapCompositeInterface = $this->allBinaryGameLayerManagerP;
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer_0();
        $viewPosition2 = $this->getViewPosition_0();
        $viewPosition2->setTiledLayer_1($tiledLayer);
        $this->updateWaypointBehavior_1($geographicMapInterface);
    }
    public function updateWaypointBehavior_1(dynamic $geographicMapInterface): void {
        $this->geographicMapCellPositionAreaBase->update_1($geographicMapInterface);
    }
    public function construct_1(dynamic $rtsPlayerLayerInterface): void {
        \org\allbinary\view\event\ViewPositionEventHandler::getInstance_0()->addListener_1($this);
        $this->animationInterface = $this->buildAnimationInterface;
        $this->hackVerticleBuild = 0;
    }
    public function select_0(): void {
        $this->rangeAnimation = $this->initRangeAnimation;
        $this->sensorRangeAnimation = $this->initSensorRangeAnimation;
        $this->setSelected_1(true);
    }
    public function deselect_0(): void {
        $animation = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0()->getInstance_1(0);
        $this->rangeAnimation = $animation;
        $this->sensorRangeAnimation = $animation;
        $this->setSelected_1(false);
    }
    public function setSelected_1(bool $selected): void {
        $this->selected = $selected;
    }
    public function isSelected_0(): bool {
        return $this->selected;
    }
    public function getPercentComplete_0(): int {
        return $this->percentCompleteP;
    }
    public function getScrollSelectionForm_0(): dynamic {
        return \org\allbinary\graphics\form\ScrollSelectionForm::getNullScrollSelectionForm_0();
    }
    public function initInputProcessors_0(): void {
        \org\allbinary\game\input\GameInputProcessorUtil::init_1($this->inputProcessorArray);
    }
    public function processBuiltTick_1(dynamic $allBinaryLayerManager): void {
        $this->animationInterface = $this->indexedButShouldBeRotationAnimationInterface;
    }
    public function processTick_1(dynamic $allBinaryLayerManager): void {
        try {
            if ($this->isCompleted_0()) {
                $this->processBuiltTick_1($allBinaryLayerManager);
            } else {
                $this->build_0();
            }
        } catch (\Throwable $jxN89351) {
            $jcN89351 = \JR::caught($jxN89351);
            if (($jcN89351 is \java\lang\Exception)) {
                $e = $jcN89351;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'processTick', $e);
            } else {
                throw $jxN89351;
            }
        }
    }
    public function processInput_1(dynamic $layerManager): void {
    }
    public function reload_0(): void {
    }
    public function onMovement_1(dynamic $trackingEvent): void {
    }
    public function onMovementFound_1(dynamic $trackingEvent): void {
    }
    public function paint_1(dynamic $graphics): void {
        parent::paintFirst_1($graphics);
        $viewPosition = $this->getViewPosition_0();
        $viewX = $viewPosition->getX_0();
        $viewY = $viewPosition->getY_0();
        $this->getAnimationInterface_0()->paintXY_3($graphics, $viewX, $viewY);
    }
    public function damage_2(int $damage, int $damageType): void {
    }
    public function getSourceId_0(): int {
        return self::$id;
    }
    public function downgrade_0(): void {
        $this->rtsLayerUtil->downgrade_1($this);
    }
    public function upgrade_0(): void {
        $this->rtsLayerUtil->upgrade_1($this);
    }
    public function isCompleted_0(): bool {
        if (($this->hackVerticleBuild < $this->BUILD_VALUE)) {
            return false;
        } else {
            return true;
        }
    }
    public function build_0(): void {
        if ($this->buildFrameTimeHelper->isTimeTNT_0()) {
            $this->animationInterface = $this->buildAnimationInterface;
            $this->verticleBuildAnimationInterface->nextFrame_0();
            $this->hackVerticleBuild = \JR::i32($this->hackVerticleBuild + 1);
        }
        $this->percentCompleteP = \JR::idiv(\JR::i32(100 * $this->hackVerticleBuild), $this->BUILD_VALUE);
        $this->getHudPaintable_0()->updateInfo_0();
    }
    public function isSelfUpgradeable_0(): bool {
        return true;
    }
    public function getCost_0(): int {
        return $this->rtsLayerUtil->getCost_1($this);
    }
    public function getDowngradeCost_0(): int {
        return $this->rtsLayerUtil->getDowngradeCost_1($this);
    }
    public function getUpgradeCost_0(): int {
        return $this->rtsLayerUtil->getUpgradeCost_1($this);
    }
    public function isUpgradeable_0(): bool {
        if (($this->getLevel_0() < $this->getMaxLevel_0())) {
            return true;
        } else {
            return false;
        }
    }
    public function isDowngradeable_0(): bool {
        if (($this->getLevel_0() > 1)) {
            return true;
        } else {
            return false;
        }
    }
    public function getLevel_0(): int {
        return $this->level;
    }
    public function setLevel_1(int $level): void {
        $this->level = $level;
    }
    public function getVerticleBuildAnimationInterface_0(): dynamic {
        return $this->verticleBuildAnimationInterface;
    }
    public function getAnimationInterface_0(): dynamic {
        return $this->animationInterface;
    }
    public function setAnimationInterface_1(dynamic $animationInterface): void {
        $this->animationInterface = $animationInterface;
    }
    public function setTarget_1(dynamic $targetGameLayer): void {
        $anotherTargetDistance = $this->layerDistanceUtil->getDistance_2($this, $targetGameLayer);
        $waypointBehaviorBase = $this->getWaypointBehavior_0();
        $waypointBehaviorBase->setTargetWithDistance_2($targetGameLayer, $anotherTargetDistance);
    }
    public function createHudPaintable_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getHudPaintable_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getMaxLevel_0(): int {
        return $this->maxLevel;
    }
    public function setMaxLevel_1(int $maxLevel): void {
        $this->maxLevel = $maxLevel;
    }
    public function getHealthInterface_0(): dynamic {
        return $this->healthInterface;
    }
    public function setHealthInterface_1(dynamic $healthInterface): void {
        $this->healthInterface = $healthInterface;
    }
    public function getRTSFormInput_0(): dynamic {
        return $this->rtsFormInput;
    }
    public function isDestroyed_0(): bool {
        return $this->destroyed;
    }
    public function setDestroyed_1(bool $destroyed): void {
        $this->destroyed = $destroyed;
        if ($this->isDestroyed_0()) {
            \org\allbinary\game\combat\destroy\DestroyedLayerProcessor::getInstance_0()->add_1($this);
            \org\allbinary\view\event\ViewPositionEventHandler::getInstance_0()->removeListener_1($this);
        }
    }
    public function getEndGeographicMapCellPositionList_0(): dynamic {
        return $this->geographicMapCellPositionAreaBase->getOccupyingGeographicMapCellPositionList_0();
    }
    public function getGeographicMapCellPositionArea_0(): dynamic {
        return $this->geographicMapCellPositionAreaBase;
    }
    public function shouldHandleStartSameAsEnd_0(): bool {
        return true;
    }
    public function handleCost_1(dynamic $ownerLayer): void {
    }
    public function getWaypointBehavior_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getParentLayer_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getRTSLayer2LogHelper_0(): dynamic {
        return $this->rtsLayer2LogHelper;
    }
    public function getWaypointLogHelper_0(): dynamic {
        return $this->waypointLogHelperP;
    }
    public function getWaypoint2LogHelper_0(): dynamic {
        return $this->waypoint2LogHelperP;
    }
    public function getWaypointRunnableLogHelper_0(): dynamic {
        return $this->waypointRunnableLogHelperP;
    }
    public function shouldAddWaypointFromBuilding_0(): bool {
        return false;
    }
    public function getCaptionAnimationHelper_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isShowMoreCaptionStates_0(): bool {
        return $this->showMoreCaptionStates;
    }
    public function init_2(dynamic $geographicMapCellHistory, dynamic $geographicMapCellPositionBasicArrayList): void {
    }
    public function getCurrentGeographicMapCellPosition_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getTopLeftGeographicMapCellPosition_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getMoveOutOfBuildAreaPath_1(dynamic $geographicMapCellPosition): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setClosestGeographicMapCellHistory_1(dynamic $pathsList): void {
    }
    public function teleportTo_1(dynamic $geographicMapCellPosition): void {
    }
    public function setLoad_1(int $resource): void {
    }
    public function getSurroundingGeographicMapCellPositionList_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function trackTo_1(dynamic $reason): void {
    }
    public function trackToDXY_2(int $dx, int $dy): void {
    }
    public function isWaypointListEmptyOrOnlyTargets_0(): bool {
        return false;
    }
    public function getTrackingEvent_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function buildingChase_2(dynamic $allbinaryLayer, dynamic $cellPosition): bool {
        return false;
    }
    public function allStop_0(): void {
    }
    public static function getMinStaticType_0(): int {
        return 1;
    }
    public static function getMaxStaticType_0(): int {
        return 4;
    }
    public static function isRTSLayer_1(dynamic $layerInterface): bool {
        if ((($layerInterface->getType_0() >= \org\allbinary\game\layer\RTSLayer::getMinStaticType_0()) && ($layerInterface->getType_0() <= \org\allbinary\game\layer\RTSLayer::getMaxStaticType_0()))) {
            return true;
        }
        return false;
    }
    public function implmentsTickableInterface_0(): bool {
        return true;
    }
    public function implmentsGameInputInterface_0(): bool {
        return true;
    }
    public function getRootName_0(): dynamic {
        return $this->rootName;
    }
    public function getRotationAnimationInterface_0(): dynamic {
        return $this->indexedButShouldBeRotationAnimationInterface;
    }
    public function setFrame_1(int $index): void {
        $this->getRotationAnimationInterface_0()->setFrame_1($index);
    }
    public function setRotationAnimationInterface_1(dynamic $rotationAnimationInterface): void {
        $this->indexedButShouldBeRotationAnimationInterface = $rotationAnimationInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayer(): void {
    \org\allbinary\game\layer\RTSLayer::jclinit();
}

