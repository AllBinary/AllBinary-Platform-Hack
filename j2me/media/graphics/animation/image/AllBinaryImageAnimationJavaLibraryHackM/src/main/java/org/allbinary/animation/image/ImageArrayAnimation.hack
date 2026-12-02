// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageArrayAnimation extends \org\allbinary\animation\IndexedAnimation {
    public dynamic $imageArray = null;
    public int $totalFrames = 0;
    public dynamic $circularIndexUtil = null;
    public int $anchor = 0;
    public static bool $jci_ImageArrayAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ImageArrayAnimation) {
            return;
        }
        self::$jci_ImageArrayAnimation = true;
    }

    public function initFields_ImageArrayAnimation(): this {
        $this->imageArray = \javax\microedition\lcdui\NullImage::$NULL_IMAGE_ARRAY;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::$NULL_CIRCULAR_INDEX_UTIL;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_ImageArrayAnimation_2(dynamic $imageArray, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_ImageArrayAnimation();
        $this->setImageArray_1($imageArray);
        return $this;
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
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
        return $this->totalFrames;
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function getImage_1(int $index): dynamic {
        return $this->imageArray->a[$index];
    }
    public function getImageArray_0(): dynamic {
        return $this->imageArray;
    }
    public function setImageArray_1(dynamic $imageArray): void {
        $this->imageArray = $imageArray;
        $this->totalFrames = \JR::alen($imageArray);
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1($this->totalFrames);
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $graphics->drawImage_4($this->imageArray->a[$this->circularIndexUtil->getIndex_0()], $x, $y, $this->anchor);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArrayAnimation(): void {
    \org\allbinary\animation\image\ImageArrayAnimation::jclinit();
}

