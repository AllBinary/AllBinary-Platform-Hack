// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class NullVehicleLayer extends \java\lang\Object_ implements \org\allbinary\game\layer\VehicleLayerInterface {
    public static bool $jci_NullVehicleLayer = false;
    public static dynamic $NULL_VEHICLE_LAYER = null;

    public static function jclinit(): void {
        if (self::$jci_NullVehicleLayer) {
            return;
        }
        self::$jci_NullVehicleLayer = true;
        self::$NULL_VEHICLE_LAYER = (new \org\allbinary\game\layer\NullVehicleLayer())->jinit_NullVehicleLayer_0();
    }

    public function initFields_NullVehicleLayer(): this {
        return $this;
    }

    public function jinit_NullVehicleLayer_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullVehicleLayer();
        return $this;
    }
    public function getName_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGroupInterface_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setPosition_3(int $x, int $y, int $z): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getHeight_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getWidth_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getHalfHeight_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getHalfWidth_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getXP_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getYP_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getZP_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getX2_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getY2_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getZ2_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isVisible_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function moveDXYZ_3(int $dx, int $dy, int $dz): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setVisible_1(bool $visible): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function implmentsTickableInterface_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function implmentsCollidableInterface_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function implmentsGameInputInterface_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function implmentsArtificialIntelligenceCompositeInterface_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getType_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getVehicleProperties_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGameKeyEventList_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getSpeedBasicDecimal_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isReadyForExplosion_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getRotationAnimationInterface_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setRotationAnimationInterface_1(dynamic $animationInterface): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isDestroyed_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isFinish_0(): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getFinalPosition_0(): int {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function handleFinish_0(): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGeographicMapCellPositionTracking_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function getGeographicMapCellHistoryArray_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setGeographicMapCellHistoryArray_1(dynamic $geographicMapCellHistory): void {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function paint_1(dynamic $graphics): void {
    }
    public function paintThreed_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NullVehicleLayer(): void {
    \org\allbinary\game\layer\NullVehicleLayer::jclinit();
}

