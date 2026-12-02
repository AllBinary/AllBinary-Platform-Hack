// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageArrayBaseRotationAnimation extends \org\allbinary\animation\RotationAnimation {
    public dynamic $imageModifierUtil = null;
    public dynamic $originalImageArray = null;
    public dynamic $imageArray = null;
    public dynamic $currentImage = null;
    public int $totalFrames = 0;
    public int $anchor = 0;
    public static bool $jci_ImageArrayBaseRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ImageArrayBaseRotationAnimation) {
            return;
        }
        self::$jci_ImageArrayBaseRotationAnimation = true;
    }

    public function initFields_ImageArrayBaseRotationAnimation(): this {
        $this->imageModifierUtil = \org\allbinary\media\image\ImageModifierUtil::getInstanceOrCreate_0();
        $this->imageArray = \javax\microedition\lcdui\NullImage::$NULL_IMAGE_ARRAY;
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public function jinit_ImageArrayBaseRotationAnimation_3(dynamic $originalImageArray, dynamic $angleInfo, dynamic $animationBehavior): this {
        $this->jinit_RotationAnimation_3($angleInfo, \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::idiv(360, $angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0())), $animationBehavior);
        $this->initFields_ImageArrayBaseRotationAnimation();
        $this->originalImageArray = $originalImageArray;
        $this->setImageArray_1($this->imageModifierUtil->getImageArray_1($originalImageArray));
        $this->currentImage = $this->imageArray->a[$this->circularIndexUtil->getIndex_0()];
        return $this;
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
    }
    public function setAlpha_1(int $alpha): void {
        if (($this->alphaP != $alpha)) {
            parent::setAlpha_1($alpha);
            $this->imageModifierUtil->reset_0();
            $index = $this->circularIndexUtil->getIndex_0();
            $this->imageModifierUtil->setAlpha_4($this->originalImageArray->a[$index], $this->imageArray->a[$index], $index, $this->alphaP);
        }
    }
    public function nextRotation_0(): void {
        parent::nextRotation_0();
        $index = $this->circularIndexUtil->getIndex_0();
        $this->imageModifierUtil->setAlpha_4($this->originalImageArray->a[$index], $this->imageArray->a[$index], $index, $this->alphaP);
        $this->currentImage = $this->imageArray->a[$index];
    }
    public function previousRotation_0(): void {
        parent::previousRotation_0();
        $index = $this->circularIndexUtil->getIndex_0();
        $this->imageModifierUtil->setAlpha_4($this->originalImageArray->a[$index], $this->imageArray->a[$index], $index, $this->alphaP);
        $this->currentImage = $this->imageArray->a[$index];
    }
    public function setFrame_1(int $index2): void {
        parent::setFrame_1($index2);
        $index = $this->circularIndexUtil->getIndex_0();
        $this->imageModifierUtil->setAlpha_4($this->originalImageArray->a[$index], $this->imageArray->a[$index], $index, $this->alphaP);
        $this->currentImage = $this->imageArray->a[$index];
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function setImageArray_1(dynamic $imageArray): void {
        $this->imageArray = $imageArray;
        $this->totalFrames = \JR::alen($imageArray);
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1($this->totalFrames);
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $graphics->drawImage_4($this->currentImage, $x, $y, $this->anchor);
    }
    public function close_0(): void {
        $disposalUtil = \org\allbinary\DisposalUtil::getInstance_0();
        $size2 = \JR::alen($this->imageArray);
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->imageArray->a[$index]);
        }
        $size = \JR::alen($this->originalImageArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->originalImageArray->a[$index]);
        }
        $disposalUtil->disposeImage_1($this->currentImage);
    }
    public function finalize_0(): void {
        $disposalUtil = \org\allbinary\DisposalUtil::getInstance_0();
        $size2 = \JR::alen($this->imageArray);
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->imageArray->a[$index]);
        }
        $size = \JR::alen($this->originalImageArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->originalImageArray->a[$index]);
        }
        $disposalUtil->disposeImage_1($this->currentImage);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArrayBaseRotationAnimation(): void {
    \org\allbinary\animation\image\ImageArrayBaseRotationAnimation::jclinit();
}

