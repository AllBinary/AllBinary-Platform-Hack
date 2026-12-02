// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai;

class ReverseVelocityBoundsVisitor extends \java\lang\Object_ implements \org\allbinary\bounds\BoundsVisitorInterface {
    public dynamic $logUtil = null;
    public dynamic $velocityInterface = null;
    public dynamic $layerInterface = null;
    public static bool $jci_ReverseVelocityBoundsVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_ReverseVelocityBoundsVisitor) {
            return;
        }
        self::$jci_ReverseVelocityBoundsVisitor = true;
    }

    public function initFields_ReverseVelocityBoundsVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ReverseVelocityBoundsVisitor_1(dynamic $layerInterface): this {
        $this->jinit_Object_0();
        $this->initFields_ReverseVelocityBoundsVisitor();
        $this->layerInterface = $layerInterface;
        $velocityInterfaceCompositeInterface = $layerInterface;
        $this->velocityInterface = $velocityInterfaceCompositeInterface->getVelocityProperties_0();
        return $this;
    }
    public function getX_0(): int {
        return $this->layerInterface->getXP_0();
    }
    public function getY_0(): int {
        return $this->layerInterface->getYP_0();
    }
    public function minX_0(): void {
        if (($this->velocityInterface->getVelocityXBasicDecimalP_0()->getUnscaled_0() < 0)) {
            $this->velocityInterface->getVelocityXBasicDecimalP_0()->multiplyint_1(-1);
        }
    }
    public function maxX_0(): void {
        if (($this->velocityInterface->getVelocityXBasicDecimalP_0()->getUnscaled_0() > 0)) {
            $this->velocityInterface->getVelocityXBasicDecimalP_0()->multiplyint_1(-1);
        }
    }
    public function minY_0(): void {
        if (($this->velocityInterface->getVelocityYBasicDecimalP_0()->getUnscaled_0() < 0)) {
            $this->velocityInterface->getVelocityYBasicDecimalP_0()->multiplyint_1(-1);
        }
    }
    public function maxY_0(): void {
        if (($this->velocityInterface->getVelocityYBasicDecimalP_0()->getUnscaled_0() > 0)) {
            $this->velocityInterface->getVelocityYBasicDecimalP_0()->multiplyint_1(-1);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ReverseVelocityBoundsVisitor(): void {
    \org\allbinary\game\ag\ai\ReverseVelocityBoundsVisitor::jclinit();
}

