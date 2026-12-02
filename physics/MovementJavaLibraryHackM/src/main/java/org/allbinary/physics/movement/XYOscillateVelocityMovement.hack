// Generated Code Do Not Modify
namespace org\allbinary\physics\movement;

class XYOscillateVelocityMovement extends \org\allbinary\physics\movement\BasicConstantVelocityMovement {
    public int $oscillateMin = 0;
    public int $oscillateMax = 0;
    public int $oscillate = 0;
    public bool $oscillatePositive = false;
    public static bool $jci_XYOscillateVelocityMovement = false;

    public static function jclinit(): void {
        if (self::$jci_XYOscillateVelocityMovement) {
            return;
        }
        self::$jci_XYOscillateVelocityMovement = true;
    }

    public function initFields_XYOscillateVelocityMovement(): this {
        return $this;
    }
    public function jinit_XYOscillateVelocityMovement_3(dynamic $speedBasicDecimal, int $oscillateMin, int $oscillateMax): this {
        $this->jinit_BasicConstantVelocityMovement_2($speedBasicDecimal, (new \org\allbinary\game\physics\velocity\VelocityProperties())->jinit_VelocityProperties_2(\JR::i32($speedBasicDecimal->getUnscaled_0()), \JR::i32($speedBasicDecimal->getUnscaled_0())));
        $this->initFields_XYOscillateVelocityMovement();
        $this->oscillateMin = $oscillateMin;
        $this->oscillateMax = $oscillateMax;
        return $this;
    }
    public function process_1(dynamic $layer): void {
        parent::process_1($layer);
        if (($this->oscillate < $this->oscillateMin)) {
            $this->oscillatePositive = true;
            $this->getVelocityProperties_0()->getVelocityYBasicDecimalP_0()->addint_1(3000);
        } else if (($this->oscillate > $this->oscillateMax)) {
            $this->oscillatePositive = false;
            $this->getVelocityProperties_0()->getVelocityYBasicDecimalP_0()->subtractint_1(3000);
        }
        if ($this->oscillatePositive) {
            $this->oscillate = \JR::i32($this->oscillate + 1);
            $this->getVelocityProperties_0()->getVelocityXBasicDecimalP_0()->addint_1(5000);
        } else {
            $this->oscillate = \JR::i32($this->oscillate - 1);
            $this->getVelocityProperties_0()->getVelocityXBasicDecimalP_0()->subtractint_1(5000);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_XYOscillateVelocityMovement(): void {
    \org\allbinary\physics\movement\XYOscillateVelocityMovement::jclinit();
}

