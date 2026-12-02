// Generated Code Do Not Modify
namespace org\allbinary\game\physics\velocity;

class DragVelocityBehavior extends \org\allbinary\game\physics\velocity\VelocityBehaviorBase {
    public static bool $jci_DragVelocityBehavior = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_DragVelocityBehavior) {
            return;
        }
        self::$jci_DragVelocityBehavior = true;
        self::$instance = (new \org\allbinary\game\physics\velocity\DragVelocityBehavior())->jinit_DragVelocityBehavior_0();
    }

    public function initFields_DragVelocityBehavior(): this {
        return $this;
    }

    public function jinit_DragVelocityBehavior_0(): this {
        $this->jinit_VelocityBehaviorBase_0();
        $this->initFields_DragVelocityBehavior();
        return $this;
    }
    public function reduce_3(dynamic $velocityProperties, int $nominator, int $denominator): void {
        if (($velocityProperties->getVelocityXBasicDecimalP_0()->getUnscaled_0() != 0)) {
            $basicDecimal = $velocityProperties->getVelocityXBasicDecimalP_0();
            $basicDecimal->multiplyint_1($nominator);
            $basicDecimal->divideint_1($denominator);
        }
        if (($velocityProperties->getVelocityYBasicDecimalP_0()->getUnscaled_0() != 0)) {
            $basicDecimal = $velocityProperties->getVelocityYBasicDecimalP_0();
            $basicDecimal->multiplyint_1($nominator);
            $basicDecimal->divideint_1($denominator);
        }
    }
    public function reduceX_3(dynamic $velocityProperties, int $nominator, int $denominator): void {
        $basicDecimal = $velocityProperties->getVelocityXBasicDecimalP_0();
        if (($basicDecimal->getUnscaled_0() != 0)) {
            $basicDecimal->multiplyint_1($nominator);
            $basicDecimal->divideint_1($denominator);
        }
    }
    public function reduceY_3(dynamic $velocityProperties, int $nominator, int $denominator): void {
        if (($velocityProperties->getVelocityYBasicDecimalP_0()->getUnscaled_0() != 0)) {
            $basicDecimal = $velocityProperties->getVelocityYBasicDecimalP_0();
            $basicDecimal->multiplyint_1($nominator);
            $basicDecimal->divideint_1($denominator);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DragVelocityBehavior(): void {
    \org\allbinary\game\physics\velocity\DragVelocityBehavior::jclinit();
}

