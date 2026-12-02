// Generated Code Do Not Modify
namespace org\allbinary\physics\movement;

class BasicGravityConstantVelocityMovement extends \org\allbinary\physics\movement\BasicConstantVelocityMovement {
    public dynamic $gravityUtil = null;
    public static bool $jci_BasicGravityConstantVelocityMovement = false;

    public static function jclinit(): void {
        if (self::$jci_BasicGravityConstantVelocityMovement) {
            return;
        }
        self::$jci_BasicGravityConstantVelocityMovement = true;
    }

    public function initFields_BasicGravityConstantVelocityMovement(): this {
        $this->gravityUtil = \org\allbinary\game\physics\acceleration\GravityUtil::getInstance_0();
        return $this;
    }
    public function jinit_BasicGravityConstantVelocityMovement_1(dynamic $speedBasicDecimal): this {
        $this->jinit_BasicConstantVelocityMovement_2($speedBasicDecimal, (new \org\allbinary\game\physics\velocity\VelocityProperties())->jinit_VelocityProperties_2(\JR::i32($speedBasicDecimal->getUnscaled_0()), \JR::i32($speedBasicDecimal->getUnscaled_0())));
        $this->initFields_BasicGravityConstantVelocityMovement();
        return $this;
    }
    public function process_1(dynamic $layer): void {
        parent::process_1($layer);
        $this->gravityUtil->process_2($this->getVelocityProperties_0(), $this->gravityUtil->GAME_GRAVITY_VELOCITY);
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGravityConstantVelocityMovement(): void {
    \org\allbinary\physics\movement\BasicGravityConstantVelocityMovement::jclinit();
}

