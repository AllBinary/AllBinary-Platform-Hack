// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageBaseRotationAnimation extends \org\allbinary\animation\RotationAnimation {
    public dynamic $image = null;
    public int $anchor = 0;
    public static bool $jci_ImageBaseRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ImageBaseRotationAnimation) {
            return;
        }
        self::$jci_ImageBaseRotationAnimation = true;
    }

    public function initFields_ImageBaseRotationAnimation(): this {
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_ImageBaseRotationAnimation_4(dynamic $image, dynamic $angleInfo, int $totalAngle, dynamic $animationBehavior): this {
        $this->jinit_RotationAnimation_3($angleInfo, \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::idiv($totalAngle, $angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0())), $animationBehavior);
        $this->initFields_ImageBaseRotationAnimation();
        $this->image = $image;
        return $this;
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $graphics->drawImage_4($this->image, $x, $y, $this->anchor);
    }
    public function getImage_0(): dynamic {
        return $this->image;
    }
    public function getWidth_0(): int {
        return $this->image->getWidth_0();
    }
    public function getHeight_0(): int {
        return $this->image->getHeight_0();
    }
    public function close_0(): void {
        \org\allbinary\DisposalUtil::getInstance_0()->disposeImage_1($this->image);
    }
    public function finalize_0(): void {
        \org\allbinary\DisposalUtil::getInstance_0()->disposeImage_1($this->image);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageBaseRotationAnimation(): void {
    \org\allbinary\animation\image\ImageBaseRotationAnimation::jclinit();
}

