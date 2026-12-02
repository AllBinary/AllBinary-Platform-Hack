// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageSegmentAnimation extends \org\allbinary\animation\image\ImageAnimation {
    public int $startX = 0;
    public int $startY = 0;
    public int $drawWidth = 0;
    public int $drawHeight = 0;
    public dynamic $circularIndexUtil = null;
    public dynamic $sequenceArray = null;
    public static bool $jci_ImageSegmentAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ImageSegmentAnimation) {
            return;
        }
        self::$jci_ImageSegmentAnimation = true;
    }

    public function initFields_ImageSegmentAnimation(): this {
        return $this;
    }
    public function jinit_ImageSegmentAnimation_3(dynamic $image, dynamic $sequenceArray, dynamic $animationBehavior): this {
        $this->jinit_ImageAnimation_2($image, $animationBehavior);
        $this->initFields_ImageSegmentAnimation();
        $this->startX = 0;
        $this->startY = 0;
        $this->drawWidth = $this->getImage_0()->getWidth_0();
        $this->drawHeight = $this->getImage_0()->getHeight_0();
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1($this->drawHeight);
        $this->sequenceArray = $sequenceArray;
        return $this;
    }
    public function nextFrame_0(): void {
        $this->circularIndexUtil->next_0();
    }
    public function previousFrame_0(): void {
        $this->circularIndexUtil->previous_0();
    }
    public function setFrame_1(int $index): void {
        $this->circularIndexUtil->setIndex_1($index);
    }
    public function getFrame_0(): int {
        return $this->circularIndexUtil->getIndex_0();
    }
    public function getSize_0(): int {
        return $this->circularIndexUtil->getSize_0();
    }
    public function setSequence_1(dynamic $sequenceArray): void {
        $this->sequenceArray = $sequenceArray;
    }
    public function getSequence_0(): dynamic {
        return $this->sequenceArray;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
    }
    public function getStartX_0(): int {
        return $this->startX;
    }
    public function setStartX_1(int $startX): void {
        $this->startX = $startX;
    }
    public function getStartY_0(): int {
        return $this->startY;
    }
    public function setStartY_1(int $startY): void {
        $this->startY = $startY;
    }
    public function getDrawWidth_0(): int {
        return $this->drawWidth;
    }
    public function setDrawWidth_1(int $drawWidth): void {
        $this->drawWidth = $drawWidth;
    }
    public function getDrawHeight_0(): int {
        return $this->drawHeight;
    }
    public function setDrawHeight_1(int $drawHeight): void {
        $this->drawHeight = $drawHeight;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageSegmentAnimation(): void {
    \org\allbinary\animation\image\ImageSegmentAnimation::jclinit();
}

