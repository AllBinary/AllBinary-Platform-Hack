// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class NullPathFindingLayer extends \java\lang\Object_ implements \org\allbinary\game\layer\PathFindingLayerInterface {
    public static bool $jci_NullPathFindingLayer = false;
    public static dynamic $NULL_PATH_FINDING_LAYER = null;

    public static function jclinit(): void {
        if (self::$jci_NullPathFindingLayer) {
            return;
        }
        self::$jci_NullPathFindingLayer = true;
        self::$NULL_PATH_FINDING_LAYER = (new \org\allbinary\game\layer\NullPathFindingLayer())->jinit_NullPathFindingLayer_0();
    }

    public function initFields_NullPathFindingLayer(): this {
        return $this;
    }

    public function jinit_NullPathFindingLayer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullPathFindingLayer();
        return $this;
    }
    public function getName_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getEndGeographicMapCellPositionList_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function shouldHandleStartSameAsEnd_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGeographicMapCellPositionArea_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getHudPaintable_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function handleCost_1(dynamic $ownerLayer): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getParentLayer_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getRTSLayer2LogHelper_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setTarget_1(dynamic $targetGameLayer): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function init_2(dynamic $geographicMapCellHistory, dynamic $geographicMapCellPositionBasicArrayList): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getMoveOutOfBuildAreaPath_1(dynamic $geographicMapCellPosition): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setClosestGeographicMapCellHistory_1(dynamic $pathsList): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function teleportTo_1(dynamic $geographicMapCellPosition): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setLoad_1(int $resource): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getSurroundingGeographicMapCellPositionList_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isSelected_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function shouldAddWaypointFromBuilding_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isShowMoreCaptionStates_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function trackTo_1(dynamic $reason): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function trackToDXY_2(int $dx, int $dy): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function buildingChase_2(dynamic $allbinaryLayer, dynamic $cellPosition): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getTrackingEvent_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function allStop_0(): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isWaypointListEmptyOrOnlyTargets_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCurrentGeographicMapCellPosition_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getTopLeftGeographicMapCellPosition_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getCaptionAnimationHelper_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getWaypointBehavior_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getWaypointLogHelper_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getWaypoint2LogHelper_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getWaypointRunnableLogHelper_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGroupInterface_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isDestroyed_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getSourceId_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_NullPathFindingLayer(): void {
    \org\allbinary\game\layer\NullPathFindingLayer::jclinit();
}

