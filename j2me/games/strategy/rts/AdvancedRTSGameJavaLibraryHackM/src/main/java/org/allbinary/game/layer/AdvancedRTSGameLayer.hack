// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class AdvancedRTSGameLayer extends \org\allbinary\game\layer\RTSLayer implements \org\allbinary\game\combat\destroy\event\DestroyedEventListenerInterface {
    public dynamic $shakeListener = null;
    public dynamic $vibration = null;
    public int $duration = 0;
    public dynamic $parentLayer = null;
    public dynamic $waypointBehaviorBase = null;
    public static bool $jci_AdvancedRTSGameLayer = false;

    public static function jclinit(): void {
        if (self::$jci_AdvancedRTSGameLayer) {
            return;
        }
        self::$jci_AdvancedRTSGameLayer = true;
    }

    public function initFields_AdvancedRTSGameLayer(): this {
        $this->parentLayer = \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER;
        $this->waypointBehaviorBase = \org\allbinary\game\tick\NullTickable::getInstance_0();
        return $this;
    }
    public static function createSimulated_0(): dynamic {
        $nullAnimationInterfaceFactoryInterface = \org\allbinary\animation\NullAnimationFactory::getFactoryInstance_0();
        $nullIndexedAnimationInterfaceFactoryInterface = \org\allbinary\animation\NullIndexedAnimationFactory::getFactoryInstance_0();
        return (new \org\allbinary\game\layer\AdvancedRTSGameLayer())->jinit_AdvancedRTSGameLayer_18(\org\allbinary\game\multiplayer\layer\RemoteInfo::$REMOTE_INFO, \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER, \org\allbinary\game\layer\AdvancedRTSProperties::createPropertiesSimulated_0(), \org\allbinary\game\identification\GroupFactory::getInstance_0()->NULL_GROUP_ARRAY, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\game\health\Health::$NULL_HEALTH, \org\allbinary\game\input\form\NullRTSFormInputFactory::getInstance_0(), $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullAnimationInterfaceFactoryInterface, $nullIndexedAnimationInterfaceFactoryInterface, \org\allbinary\animation\NullIndexedAnimationFactory::getFactoryInstance_0(), \org\allbinary\graphics\RectangleFactory::$SINGLETON, 0, 0, (new \org\allbinary\game\view\TileLayerPositionIntoViewPosition())->jinit_TileLayerPositionIntoViewPosition_0());
    }
    public function jinit_AdvancedRTSGameLayer_18(dynamic $remoteInfo, dynamic $parentLayer, dynamic $advancedRTSProperties, dynamic $groupInterface, dynamic $rootName, dynamic $name, dynamic $healthInterface, dynamic $rtsFormInput, dynamic $animationInterfaceFactoryInterface, dynamic $emptyAnimationInterfaceFactoryInterface, dynamic $baseAnimationInterfaceFactoryInterface, dynamic $buildAnimationInterfaceFactoryInterface, dynamic $verticleBuildAnimationInterfaceFactoryInterface, dynamic $proceduralAnimationInterfaceFactoryInterface, dynamic $rectangle, int $x, int $y, dynamic $viewPosition): this {
        $this->jinit_RTSLayer_16($remoteInfo, $groupInterface, $rootName, $name, $healthInterface, $rtsFormInput, $animationInterfaceFactoryInterface, $emptyAnimationInterfaceFactoryInterface, $baseAnimationInterfaceFactoryInterface, $buildAnimationInterfaceFactoryInterface, $verticleBuildAnimationInterfaceFactoryInterface, $proceduralAnimationInterfaceFactoryInterface, $rectangle, $x, $y, $viewPosition);
        $this->initFields_AdvancedRTSGameLayer();
        $this->setVisible_1(false);
        $this->setWaypointBehavior_1((new \org\allbinary\game\layer\WaypointBehaviorBase())->jinit_WaypointBehaviorBase_0());
        $this->shakeListener = $advancedRTSProperties->shakeListener;
        $this->vibration = $advancedRTSProperties->vibration;
        $this->duration = $advancedRTSProperties->duration;
        $this->setParentLayer_1($parentLayer);
        return $this;
    }
    public function updateWaypointBehavior_1(dynamic $geographicMapInterface): void {
        parent::updateWaypointBehavior_1($geographicMapInterface);
        $this->getWaypointBehavior_0()->getWaypoint_0()->setAllBinaryGameLayerManager_1($this->allBinaryGameLayerManagerP);
    }
    public function initVisibility_1(dynamic $rtsPlayerLayerInterface): void {
        $advancedRTSPlayerLayerInterface = $rtsPlayerLayerInterface;
        if (($advancedRTSPlayerLayerInterface->isLocalPlayer_0() || (\JR::same($advancedRTSPlayerLayerInterface->getGameType_0(), \org\allbinary\game\GameTypeFactory::getInstance_0()->BOT)))) {
            $this->setVisible_1(true);
        } else {
            $this->setVisible_1(false);
        }
    }
    public function construct_1(dynamic $rtsPlayerLayerInterface): void {
        parent::construct_1($rtsPlayerLayerInterface);
        $this->initVisibility_1($rtsPlayerLayerInterface);
        \org\allbinary\game\layer\building\event\BuildingEventHandler::getInstance_0()->addListenerInterface_1($this->getWaypointBehavior_0()->getWaypoint_0());
    }
    public function setDestroyed_1(bool $destroyed): void {
        parent::setDestroyed_1($destroyed);
        if ($this->isDestroyed_0()) {
            \org\allbinary\game\layer\building\event\BuildingEventHandler::getInstance_0()->removeListener_1($this->getWaypointBehavior_0()->getWaypoint_0());
            \org\allbinary\game\layer\building\event\BuildingEventHandler::getInstance_0()->removeListener_1($this);
            \org\allbinary\game\combat\destroy\event\DestroyedEventHandler::getInstance_0()->addListener_1($this);
            \org\allbinary\game\layer\RTSLayerUtil::getInstance_0()->destroyAndClear_1($this->getWaypointBehavior_0()->getOwnedWaypointList_0());
        }
    }
    public function getParentLayer_0(): dynamic {
        return $this->parentLayer;
    }
    public function setParentLayer_1(dynamic $parentLayer): void {
        $this->parentLayer = $parentLayer;
    }
    public function getWaypointBehavior_0(): dynamic {
        return $this->waypointBehaviorBase;
    }
    public function setWaypointBehavior_1(dynamic $unitWaypointHelper): void {
        $this->waypointBehaviorBase = $unitWaypointHelper;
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
        if ((!\JR::same($this->parentLayer, \org\allbinary\game\layer\NullPathFindingLayer::$NULL_PATH_FINDING_LAYER))) {
            $parentAdvancedRTSGameLayer = $this->parentLayer;
            if (($parentAdvancedRTSGameLayer->getType_0() != 1)) {
                return true;
            }
        }
        return false;
    }
    public function isWaypointListEmptyOrOnlyTargets_0(): bool {
        if (($this->getType_0() != 1)) {
            return true;
        }
        return false;
    }
    public function buildingChase_2(dynamic $allbinaryLayer, dynamic $cellPosition): bool {
        $geographicMapCellPosition = $this->getCurrentGeographicMapCellPosition_0();
        $buildingDirection = \org\allbinary\media\graphics\geography\map\GeographicMapDirectionUtil::getInstance_0()->getDirectionFromCellPositionToAdjacentCellPosition_2($geographicMapCellPosition, $cellPosition);
        $angleInfo = $this->getRotationAnimationInterface_0()->getAngleInfoP_0();
        $angle = \org\allbinary\math\FrameUtil::getInstance_0()->adjustAngleToFrameAngle_1(\JR::i32($angleInfo->getAngle_0() + 90));
        $gameKeyEventFactory = \org\allbinary\game\input\event\GameKeyEventFactory::getInstance_0();
        if ((\JR::same($buildingDirection, \org\allbinary\direction\DirectionFactory::getInstance_0()->UP))) {
            $this->rtsLayer2LogHelper->buildingAbove_1($this);
            if ((($angle > 180) && ($angle < 360))) {
                $this->rtsLayer2LogHelper->buildingChaseLeft_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$LEFT));
                if (($angle <= 190)) {
                    return true;
                }
            } else {
                $this->rtsLayer2LogHelper->buildingChaseRight_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$RIGHT));
                if (($angle >= 170)) {
                    return true;
                }
            }
        } else if ((\JR::same($buildingDirection, \org\allbinary\direction\DirectionFactory::getInstance_0()->DOWN))) {
            $this->rtsLayer2LogHelper->buildingDown_1($this);
            if ((($angle > 180) && ($angle < 360))) {
                $this->rtsLayer2LogHelper->buildingChaseLeft_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$RIGHT));
                if (($angle > 315)) {
                    return true;
                }
            } else {
                $this->rtsLayer2LogHelper->buildingChaseRight_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$LEFT));
                if (($angle < 45)) {
                    return true;
                }
            }
        } else if ((\JR::same($buildingDirection, \org\allbinary\direction\DirectionFactory::getInstance_0()->LEFT))) {
            $this->rtsLayer2LogHelper->buildingLeft_0();
            if ((($angle > 90) && ($angle < 270))) {
                $this->rtsLayer2LogHelper->buildingChaseDown_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$LEFT));
                if (($angle < 135)) {
                    return true;
                }
            } else {
                $this->rtsLayer2LogHelper->buildingChaseUp_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$RIGHT));
                if (($angle > 45)) {
                    return true;
                }
            }
        } else if ((\JR::same($buildingDirection, \org\allbinary\direction\DirectionFactory::getInstance_0()->RIGHT))) {
            $this->rtsLayer2LogHelper->buildingRight_0();
            if ((($angle > 90) && ($angle < 270))) {
                $this->rtsLayer2LogHelper->buildingChaseDown_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$RIGHT));
                if (($angle > 225)) {
                    return true;
                }
            } else {
                $this->rtsLayer2LogHelper->buildingChaseUp_2($this, $angle);
                $this->getGameKeyEventList_0()->add_1($gameKeyEventFactory->getInstanceForKey_2($this, \javax\microedition\lcdui\Canvas::$LEFT));
                if ((($angle < 315) && ($angle > 180))) {
                    return true;
                }
            }
        } else {
            return true;
        }
        return false;
    }
    public function getSurroundingGeographicMapCellPositionList_0(): dynamic {
        $geographicMapCompositeInterface = $this->allBinaryGameLayerManagerP;
        $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface_0()->a[0];
        $this->geographicMapCellPositionAreaBase->update_1($geographicMapInterface);
        return $this->geographicMapCellPositionAreaBase->getSurroundingGeographicMapCellPositionList_0();
    }
    public function setSelected_1(bool $selected): void {
        parent::setSelected_1($selected);
        if ($this->debug) {
            if ($selected) {
                $this->waypointLogHelperP = \org\allbinary\game\layer\waypoint\WaypointSelectedLogHelper::getInstance_0();
                $this->waypoint2LogHelperP = \org\allbinary\game\layer\waypoint\Waypoint2SelectedLogHelper::getInstance_0();
                $this->waypointRunnableLogHelperP = \org\allbinary\game\layer\waypoint\WaypointRunnableSelectedLogHelper::getInstance_0();
            } else {
                $this->waypointLogHelperP = \org\allbinary\game\layer\waypoint\WaypointLogHelper::getInstance_0();
                $this->waypoint2LogHelperP = \org\allbinary\game\layer\waypoint\Waypoint2LogHelper::getInstance_0();
                $this->waypointRunnableLogHelperP = \org\allbinary\game\layer\waypoint\WaypointRunnableLogHelper::getInstance_0();
            }
        }
    }
    public function onDestroyed_1(dynamic $destroyedEvent): void {
        try {
            $layerInterface = $destroyedEvent->getLayerInterface_0();
            if ((\JR::same($layerInterface, $this))) {
                \org\allbinary\game\combat\destroy\event\DestroyedEventHandler::getInstance_0()->removeListener_1($this);
                $waypoint = $this->getWaypointBehavior_0()->getWaypoint_0();
                $waypoint->reset_0();
            }
        } catch (\Throwable $jxN97749) {
            $jcN97749 = \JR::caught($jxN97749);
            if (($jcN97749 is \java\lang\Exception)) {
                $e = $jcN97749;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'onDestroyed', $e);
            } else {
                throw $jxN97749;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvancedRTSGameLayer(): void {
    \org\allbinary\game\layer\AdvancedRTSGameLayer::jclinit();
}

