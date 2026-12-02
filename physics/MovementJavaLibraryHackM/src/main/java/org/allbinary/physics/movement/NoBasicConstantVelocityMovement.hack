// Generated Code Do Not Modify
namespace org\allbinary\physics\movement;

class NoBasicConstantVelocityMovement extends \org\allbinary\physics\movement\BasicConstantVelocityMovement {
    public static bool $jci_NoBasicConstantVelocityMovement = false;

    public static function jclinit(): void {
        if (self::$jci_NoBasicConstantVelocityMovement) {
            return;
        }
        self::$jci_NoBasicConstantVelocityMovement = true;
    }

    public function initFields_NoBasicConstantVelocityMovement(): this {
        return $this;
    }
    public function jinit_NoBasicConstantVelocityMovement_0(): this {
        $this->jinit_BasicConstantVelocityMovement_2(\org\allbinary\logic\math\BasicDecimal::$ZERO_BIGDECIMAL, (new \org\allbinary\game\physics\velocity\BasicVelocityProperties())->jinit_BasicVelocityProperties_0());
        $this->initFields_NoBasicConstantVelocityMovement();
        return $this;
    }
    public function process_1(dynamic $layer): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NoBasicConstantVelocityMovement(): void {
    \org\allbinary\physics\movement\NoBasicConstantVelocityMovement::jclinit();
}

