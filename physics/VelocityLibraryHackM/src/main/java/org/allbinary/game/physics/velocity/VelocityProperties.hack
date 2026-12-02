// Generated Code Do Not Modify
namespace org\allbinary\game\physics\velocity;

class VelocityProperties extends \org\allbinary\game\physics\velocity\BasicVelocityProperties implements \org\allbinary\game\physics\velocity\VelocityInterface {
    public int $maxForwardVelocity = 0;
    public int $maxReverseVelocity = 0;
    public static bool $jci_VelocityProperties = false;
    public static dynamic $NULL_VELOCITY_PROPERTIES = null;

    public static function jclinit(): void {
        if (self::$jci_VelocityProperties) {
            return;
        }
        self::$jci_VelocityProperties = true;
        self::$NULL_VELOCITY_PROPERTIES = (new \org\allbinary\game\physics\velocity\VelocityProperties())->jinit_VelocityProperties_2(0, 0);
    }

    public function initFields_VelocityProperties(): this {
        return $this;
    }
    public function jinit_VelocityProperties_2(int $maxForwardVelocity, int $maxReverseVelocity): this {
        $this->jinit_BasicVelocityProperties_0();
        $this->initFields_VelocityProperties();
        $this->setMaxForwardVelocity_1($maxForwardVelocity);
        $this->setMaxReverseVelocity_1($maxReverseVelocity);
        return $this;
    }
    public function getMaxForwardVelocity_0(): int {
        return $this->maxForwardVelocity;
    }
    public function setMaxForwardVelocity_1(int $maxForwardVelocity): void {
        $this->maxForwardVelocity = $maxForwardVelocity;
    }
    public function getMaxReverseVelocity_0(): int {
        return $this->maxReverseVelocity;
    }
    public function setMaxReverseVelocity_1(int $maxReverseVelocity): void {
        $this->maxReverseVelocity = $maxReverseVelocity;
    }
    public function limitMaxXYForwardVelocity_0(): void {
        $this->limitMaxXYVelocity_1($this->getMaxForwardVelocity_0());
    }
    public function limitMaxXYReverseVelocity_0(): void {
        $this->limitMaxXYVelocity_1($this->getMaxReverseVelocity_0());
    }
    public function limitMaxYForwardVelocity_0(): void {
        $this->limitMaxYVelocity_1($this->getMaxForwardVelocity_0());
    }
    public function limitMaxYReverseVelocity_0(): void {
        $this->limitMaxYVelocity_1($this->getMaxReverseVelocity_0());
    }
    public function limitMaxXForwardVelocity_0(): void {
        $this->limitMaxXVelocity_1($this->getMaxForwardVelocity_0());
    }
    public function limitMaxXReverseVelocity_0(): void {
        $this->limitMaxXVelocity_1($this->getMaxReverseVelocity_0());
    }
    public function isOverXYMaxForwardVelocity_0(): bool {
        return $this->isOverXYMaxVelocity_1($this->getMaxForwardVelocity_0());
    }
    public function isOverXYMaxReverseVelocity_0(): bool {
        return $this->isOverXYMaxVelocity_1($this->getMaxReverseVelocity_0());
    }
    public function limitXYToForwardAndReverseMaxVelocity_0(): void {
        $this->limitMaxXYForwardVelocity_0();
        $this->limitMaxXYReverseVelocity_0();
    }
    public function limitMaxXYVelocity_1(int $maxVelocity): void {
        $this->limitMaxXVelocity_1($maxVelocity);
        $this->limitMaxYVelocity_1($maxVelocity);
    }
    public function limitMaxPositiveYVelocity_1(int $maxVelocity): void {
        if (($this->velocityYBasicDecimal->getUnscaled_0() > $maxVelocity)) {
            $this->velocityYBasicDecimal->setint_1($maxVelocity);
        }
    }
    public function limitMaxNegativeYVelocity_1(int $maxVelocity): void {
        if (($this->velocityYBasicDecimal->getUnscaled_0() < \JR::i32(-$maxVelocity))) {
            $this->velocityYBasicDecimal->setint_1(\JR::i32(-$maxVelocity));
        }
    }
    public function limitMaxYVelocity_1(int $maxVelocity): void {
        $this->limitMaxPositiveYVelocity_1($maxVelocity);
        $this->limitMaxNegativeYVelocity_1($maxVelocity);
    }
    public function limitMaxXVelocity_1(int $maxVelocity): void {
        if (($this->velocityXBasicDecimal->getUnscaled_0() > $maxVelocity)) {
            $this->velocityXBasicDecimal->setint_1($maxVelocity);
        }
        if (($this->velocityXBasicDecimal->getUnscaled_0() < \JR::i32(-$maxVelocity))) {
            $this->velocityXBasicDecimal->setint_1(\JR::i32(-$maxVelocity));
        }
    }
    public function isOverXYMaxVelocity_1(int $maxVelocity): bool {
        if (($this->velocityXBasicDecimal->getUnscaled_0() > $maxVelocity)) {
            return true;
        }
        if (($this->velocityXBasicDecimal->getUnscaled_0() < \JR::i32(-$maxVelocity))) {
            return true;
        }
        if (($this->velocityYBasicDecimal->getUnscaled_0() > $maxVelocity)) {
            return true;
        }
        if (($this->velocityYBasicDecimal->getUnscaled_0() < \JR::i32(-$maxVelocity))) {
            return true;
        }
        return false;
    }
    public function setVelocityi_3(int $magnitude, int $angle, int $otherAngle): void {
        parent::setVelocityi_3($magnitude, $angle, $otherAngle);
        $this->limitXYToForwardAndReverseMaxVelocity_0();
    }
    public function addVelocityi_3(int $magnitude, int $angle, int $otherAngle): void {
        parent::addVelocityi_3($magnitude, $angle, $otherAngle);
        $this->limitXYToForwardAndReverseMaxVelocity_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_VelocityProperties(): void {
    \org\allbinary\game\physics\velocity\VelocityProperties::jclinit();
}

