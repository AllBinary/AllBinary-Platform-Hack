// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class RTSLayerLogHelper extends \java\lang\Object_ {
    public static bool $jci_RTSLayerLogHelper = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_RTSLayerLogHelper) {
            return;
        }
        self::$jci_RTSLayerLogHelper = true;
        self::$instance = (new \org\allbinary\game\layer\RTSLayerLogHelper())->jinit_RTSLayerLogHelper_0();
    }

    public function initFields_RTSLayerLogHelper(): this {
        return $this;
    }

    public function jinit_RTSLayerLogHelper_0(): this {
        $this->jinit_Object_0();
        $this->initFields_RTSLayerLogHelper();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setClosestGeographicMapCellHistory_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $pathsList): void {
    }
    public function trackTo_5(dynamic $associatedAdvancedRTSGameLayer, dynamic $nextUnvisitedPathGeographicMapCellPosition, int $dx, int $dy, dynamic $reason): void {
    }
    public function turnTo_8(dynamic $associatedAdvancedRTSGameLayer, int $dx, int $dy, dynamic $angleInfo, int $angle, dynamic $movementAngle, bool $evading, int $targetAngle): void {
    }
    public function doneMoving_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function closeEnough_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function movingLeft_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function movingRight_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function movingUp_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function movingDown_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function currentMoveEnded_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function evade_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function rotateLeft_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function rotateRight_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function handle_2(dynamic $associatedAdvancedRTSGameLayer, dynamic $movementAngle): void {
    }
    public function noRotation_1(dynamic $associatedAdvancedRTSGameLayer): void {
    }
    public function notOnPath_4(dynamic $associatedAdvancedRTSGameLayer, dynamic $geographicMapCellHistory, dynamic $currentGeographicMapCellPosition, dynamic $pathList): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_RTSLayerLogHelper(): void {
    \org\allbinary\game\layer\RTSLayerLogHelper::jclinit();
}

