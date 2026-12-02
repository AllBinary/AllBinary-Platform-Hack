// Generated Code Do Not Modify
namespace org\allbinary\physics\movement;

class CustomGravityConstantVelocityMovement extends \org\allbinary\physics\movement\BasicConstantVelocityMovement {
    public int $customGravity = 0;
    public dynamic $gravityUtil = null;
    public static bool $jci_CustomGravityConstantVelocityMovement = false;

    public static function jclinit(): void {
        if (self::$jci_CustomGravityConstantVelocityMovement) {
            return;
        }
        self::$jci_CustomGravityConstantVelocityMovement = true;
    }

    public function initFields_CustomGravityConstantVelocityMovement(): this {
        $this->gravityUtil = \org\allbinary\game\physics\acceleration\GravityUtil::getInstance_0();
        return $this;
    }
    public function jinit_CustomGravityConstantVelocityMovement_2(dynamic $speedBasicDecimal, int $customGravity): this {
        $this->jinit_BasicConstantVelocityMovement_2($speedBasicDecimal, (new \org\allbinary\game\physics\velocity\VelocityProperties())->jinit_VelocityProperties_2(\JR::i32($speedBasicDecimal->getUnscaled_0()), \JR::i32($speedBasicDecimal->getUnscaled_0())));
        $this->initFields_CustomGravityConstantVelocityMovement();
        $this->customGravity = $customGravity;
        return $this;
    }
    public function process_1(dynamic $layer): void {
        parent::process_1($layer);
        $this->gravityUtil->process_2($this->getVelocityProperties_0(), $this->customGravity);
        $velocityProperties = $this->getVelocityProperties_0();
        $velocityProperties->limitMaxYForwardVelocity_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomGravityConstantVelocityMovement(): void {
    \org\allbinary\physics\movement\CustomGravityConstantVelocityMovement::jclinit();
}

