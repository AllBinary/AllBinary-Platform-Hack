// Generated Code Do Not Modify
namespace org\allbinary\animation\image\sprite;

class HackRotationSpriteIndexedAnimation extends \org\allbinary\animation\RotationAnimation {
    public dynamic $sprite = null;
    public dynamic $image = null;
    public static bool $jci_HackRotationSpriteIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_HackRotationSpriteIndexedAnimation) {
            return;
        }
        self::$jci_HackRotationSpriteIndexedAnimation = true;
    }

    public function initFields_HackRotationSpriteIndexedAnimation(): this {
        return $this;
    }
    public function jinit_HackRotationSpriteIndexedAnimation_4(dynamic $sprite, dynamic $image, dynamic $angleInfo, dynamic $animationBehavior): this {
        $this->jinit_RotationAnimation_3($angleInfo, \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::idiv(360, $angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0())), $animationBehavior);
        $this->initFields_HackRotationSpriteIndexedAnimation();
        $this->sprite = $sprite;
        $this->image = $image;
        return $this;
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
    }
    public function paintFrame_4(dynamic $g, int $frame, int $x, int $y): void {
        $this->setFrame_1($frame);
        $this->paintXY_3($g, $x, $y);
    }
    public function paintXY_3(dynamic $g, int $x, int $y): void {
        $this->sprite->setPosition_2($x, $y);
        $this->paint_1($g);
    }
    public function paint_1(dynamic $g): void {
        $this->sprite->paint_1($g);
    }
    public function nextRotation_0(): void {
        $this->sprite->nextFrame_0();
    }
    public function previousRotation_0(): void {
        $this->sprite->prevFrame_0();
    }
    public function getSize_0(): int {
        return $this->sprite->getRawFrameCount_0();
    }
    public function setFrame_1(int $frame): void {
        $this->sprite->setFrame_1($frame);
    }
    public function getFrame_0(): int {
        return $this->sprite->getFrame_0();
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_HackRotationSpriteIndexedAnimation(): void {
    \org\allbinary\animation\image\sprite\HackRotationSpriteIndexedAnimation::jclinit();
}

