// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageAnimation extends \org\allbinary\animation\IndexedAnimation {
    public dynamic $image = null;
    public int $anchor = 0;
    public static bool $jci_ImageAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ImageAnimation) {
            return;
        }
        self::$jci_ImageAnimation = true;
    }

    public function initFields_ImageAnimation(): this {
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_ImageAnimation_2(dynamic $image, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_ImageAnimation();
        $this->image = $image;
        return $this;
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
    }
    public function nextFrame_0(): void {
    }
    public function previousFrame_0(): void {
    }
    public function setFrame_1(int $index): void {
    }
    public function getFrame_0(): int {
        return 0;
    }
    public function getSize_0(): int {
        return 1;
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
    public function close_0(): void {
        \org\allbinary\DisposalUtil::getInstance_0()->disposeImage_1($this->image);
    }
    public function finalize_0(): void {
        \org\allbinary\DisposalUtil::getInstance_0()->disposeImage_1($this->image);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageAnimation(): void {
    \org\allbinary\animation\image\ImageAnimation::jclinit();
}

