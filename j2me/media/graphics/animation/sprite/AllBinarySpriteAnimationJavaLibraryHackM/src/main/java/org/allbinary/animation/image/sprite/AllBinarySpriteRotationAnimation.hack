// Generated Code Do Not Modify
namespace org\allbinary\animation\image\sprite;

class AllBinarySpriteRotationAnimation extends \org\allbinary\animation\image\sprite\HackRotationSpriteIndexedAnimation {
    public static bool $jci_AllBinarySpriteRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinarySpriteRotationAnimation) {
            return;
        }
        self::$jci_AllBinarySpriteRotationAnimation = true;
    }

    public function initFields_AllBinarySpriteRotationAnimation(): this {
        return $this;
    }
    public function jinit_AllBinarySpriteRotationAnimation_3(dynamic $sprite, dynamic $image, dynamic $animationBehavior): this {
        $this->jinit_HackRotationSpriteIndexedAnimation_4($sprite, $image, \org\allbinary\math\AngleInfo::getInstance_1(\JR::i16((\JR::idiv(\org\allbinary\math\AngleFactory::getInstance_0()->TOTAL_ANGLE, $sprite->getRawFrameCount_0())))), $animationBehavior);
        $this->initFields_AllBinarySpriteRotationAnimation();
        $this->angleInfo->adjustAngle_1($this->sprite->getFrame_0());
        return $this;
    }
    public function nextRotation_0(): void {
        $this->sprite->nextFrame_0();
        $this->angleInfo->adjustAngle_1($this->sprite->getFrame_0());
    }
    public function previousRotation_0(): void {
        $this->sprite->prevFrame_0();
        $this->angleInfo->adjustAngle_1($this->sprite->getFrame_0());
    }
    public function setFrameByDirection_1(dynamic $direction): void {
        $angle = $this->directionUtil->getFrameAngle_1($direction);
        $this->adjustFrameToAngle_1($angle);
    }
    public function setFrameToAngle_1(dynamic $angle): void {
        $this->adjustFrameToAngle_1($angle);
    }
    public function setFrame_1(int $index): void {
        $this->sprite->setFrame_1($index);
        $this->angleInfo->adjustAngle_1($this->getFrame_0());
    }
    public function adjustFrameToAngle_1(dynamic $angle): void {
        $this->adjustFrame_1($angle->getValue_0());
    }
    public function adjustFrame_1(int $angle): void {
        $this->setFrame_1($this->frameUtil->getFrameForAngle_2($angle, $this->angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0()));
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinarySpriteRotationAnimation(): void {
    \org\allbinary\animation\image\sprite\AllBinarySpriteRotationAnimation::jclinit();
}

