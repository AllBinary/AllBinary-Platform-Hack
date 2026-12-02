// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class LeftToRightImageAnimation extends \org\allbinary\animation\image\ImageSegmentAnimation {
    public int $currentWidth = 0;
    public int $anchor = 0;
    public static bool $jci_LeftToRightImageAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_LeftToRightImageAnimation) {
            return;
        }
        self::$jci_LeftToRightImageAnimation = true;
    }

    public function initFields_LeftToRightImageAnimation(): this {
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_LeftToRightImageAnimation_3(dynamic $image, dynamic $sequenceArray, dynamic $animationBehavior): this {
        $this->jinit_ImageSegmentAnimation_3($image, $sequenceArray, $animationBehavior);
        $this->initFields_LeftToRightImageAnimation();
        $this->currentWidth = 0;
        if (($this->getSequence_0()->a[0] == -1)) {
            $this->setFrame_1(\JR::i32($this->getSize_0() - 1));
        }
        return $this;
    }
    public function nextFrame_0(): void {
        if (($this->getSequence_0()->a[0] == -1)) {
            parent::previousFrame_0();
        } else {
            parent::nextFrame_0();
        }
        $this->update_0();
    }
    public function previousFrame_0(): void {
        if (($this->getSequence_0()->a[0] == -1)) {
            parent::nextFrame_0();
        } else {
            parent::previousFrame_0();
        }
        $this->update_0();
    }
    public function setFrame_1(int $index): void {
        parent::setFrame_1($index);
        $this->update_0();
    }
    public function update_0(): void {
        $this->currentWidth = \JR::idiv(\JR::i32($this->getDrawWidth_0() * $this->getFrame_0()), $this->getSize_0());
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $graphics->drawRegion_9($this->getImage_0(), $this->getStartX_0(), $this->getStartY_0(), $this->currentWidth, $this->getDrawHeight_0(), \javax\microedition\lcdui\game\Sprite::$TRANS_NONE, $x, $y, $this->anchor);
    }
}

<<__DynamicallyCallable>>
function jclinit_LeftToRightImageAnimation(): void {
    \org\allbinary\animation\image\LeftToRightImageAnimation::jclinit();
}

