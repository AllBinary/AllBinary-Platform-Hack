// Generated Code Do Not Modify
namespace org\allbinary\physics\movement;

class DelayedConstantVelocityMovement extends \org\allbinary\physics\movement\BasicConstantVelocityMovement {
    public dynamic $timeDelayHelper = null;
    public static bool $jci_DelayedConstantVelocityMovement = false;

    public static function jclinit(): void {
        if (self::$jci_DelayedConstantVelocityMovement) {
            return;
        }
        self::$jci_DelayedConstantVelocityMovement = true;
    }

    public function initFields_DelayedConstantVelocityMovement(): this {
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(60);
        return $this;
    }
    public function jinit_DelayedConstantVelocityMovement_2(dynamic $basicDecimal, dynamic $velocityProperties): this {
        $this->jinit_BasicConstantVelocityMovement_2($basicDecimal, $velocityProperties);
        $this->initFields_DelayedConstantVelocityMovement();
        return $this;
    }
    public function init_3(dynamic $speedBasicDecimal, int $angle, int $otherAngle): void {
    }
    public function process_1(dynamic $layer): void {
        if ($this->timeDelayHelper->isTime_1(\org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0()->startTime)) {
            parent::process_1($layer);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DelayedConstantVelocityMovement(): void {
    \org\allbinary\physics\movement\DelayedConstantVelocityMovement::jclinit();
}

