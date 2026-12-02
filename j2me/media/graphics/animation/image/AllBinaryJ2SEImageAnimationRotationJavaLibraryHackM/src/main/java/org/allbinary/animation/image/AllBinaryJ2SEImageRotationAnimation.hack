// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AllBinaryJ2SEImageRotationAnimation extends \org\allbinary\animation\image\ImageBaseRotationAnimation {
    public dynamic $imageRotationUtil = null;
    public dynamic $imageModifierUtil = null;
    public dynamic $realOriginalImage = null;
    public dynamic $originalImageArray = null;
    public dynamic $twoImages = null;
    public dynamic $imageToShow = null;
    public int $bufferedImageIndex = 0;
    public num $lastScaleX = 0.0;
    public num $lastScaleY = 0.0;
    public num $scaleX = 0.0;
    public num $scaleY = 0.0;
    public num $maxScaleX = 0.0;
    public num $maxScaleY = 0.0;
    public dynamic $alphaProcessor = null;
    public dynamic $setColorProcessor = null;
    public dynamic $changeColorProcessor = null;
    public dynamic $scaleProcessor = null;
    public static bool $jci_AllBinaryJ2SEImageRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryJ2SEImageRotationAnimation) {
            return;
        }
        self::$jci_AllBinaryJ2SEImageRotationAnimation = true;
    }

    public function initFields_AllBinaryJ2SEImageRotationAnimation(): this {
        $this->imageRotationUtil = \org\allbinary\media\image\ImageRotationUtil::getInstance_0();
        $this->imageModifierUtil = \org\allbinary\media\image\ImageModifierUtil::getInstanceOrCreate_0();
        $this->originalImageArray = \JR::newArray(1, null);
        $this->twoImages = \JR::newArray(2, null);
        $this->lastScaleX = \JR::f32(1.0);
        $this->lastScaleY = \JR::f32(1.0);
        $this->scaleX = \JR::f32(1.0);
        $this->scaleY = \JR::f32(1.0);
        $this->alphaProcessor = \org\allbinary\animation\image\ModifierBaseProcessor::getInstance_0();
        $this->setColorProcessor = \org\allbinary\animation\image\ModifierBaseProcessor::getInstance_0();
        $this->changeColorProcessor = \org\allbinary\animation\image\ModifierBaseProcessor::getInstance_0();
        $this->scaleProcessor = \org\allbinary\animation\image\ScaleProcessor::getInstance_0();
        return $this;
    }
    public function jinit_AllBinaryJ2SEImageRotationAnimation_5(dynamic $originalImage, dynamic $image, dynamic $angleInfo, int $totalAngle, dynamic $animationBehavior): this {
        $this->jinit_ImageBaseRotationAnimation_4($image, $angleInfo, $totalAngle, $animationBehavior);
        $this->initFields_AllBinaryJ2SEImageRotationAnimation();
        $this->realOriginalImage = $originalImage;
        $this->originalImageArray->a[0] = $originalImage;
        $this->imageToShow = $image;
        $this->twoImages->a[0] = $image;
        $this->twoImages->a[1] = \org\allbinary\media\image\ImageCopyUtil::getInstance_0()->createImageForRotation_1($image);
        return $this;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $changed = false;
        if ((($this->getBasicColorP_0() === null) || (\JV::intValue_0($this->getBasicColorP_0()) != $basicColor->intValue_0()))) {
            $changed = true;
        }
        parent::setBasicColorP_1($basicColor);
        if ($changed) {
            $this->setColorProcessor = \org\allbinary\animation\image\SetColorProcessor::getInstance_0();
            $this->updateImage_0();
        }
    }
    public function changeBasicColor_1(dynamic $basicColor): void {
        $changed = false;
        if ((($this->getChangeBasicColor_0() === null) || (\JV::intValue_0($this->getChangeBasicColor_0()) != $basicColor->intValue_0()))) {
            $changed = true;
        }
        parent::changeBasicColor_1($basicColor);
        if ($changed) {
            $this->changeColorProcessor = \org\allbinary\animation\image\ChangeColorProcessor::getInstance_0();
            $this->updateImage_0();
        }
    }
    public function setAlpha_1(int $alpha): void {
        $changed = false;
        if (($this->alphaP != $alpha)) {
            $changed = true;
        }
        parent::setAlpha_1($alpha);
        if ($changed) {
            $this->alphaProcessor = \org\allbinary\animation\image\AlphaProcessor::getInstance_0();
            $this->updateImage_0();
        }
    }
    public function setScale_2(num $scaleX, num $scaleY): void {
        $this->scaleX = $scaleX;
        $this->scaleY = $scaleY;
        if ((($this->scaleX != $this->lastScaleX) || ($this->scaleY != $this->lastScaleY))) {
            $this->scaleProcessor->update_8($this->realOriginalImage, $this->originalImageArray, $this->twoImages, $this->bufferedImageIndex, $this->scaleX, $this->scaleY, $this->maxScaleX, $this->maxScaleY);
            $this->updateImage_0();
        }
        $this->lastScaleX = $this->scaleX;
        $this->lastScaleY = $this->scaleY;
    }
    public function setMaxScale_2(num $maxScaleX, num $maxScaleY): void {
        $this->maxScaleX = $maxScaleX;
        $this->maxScaleY = $maxScaleY;
        $this->scaleProcessor->update_8($this->realOriginalImage, $this->originalImageArray, $this->twoImages, $this->bufferedImageIndex, $this->scaleX, $this->scaleY, $this->maxScaleX, $this->maxScaleY);
        $this->updateImage_0();
    }
    public function nextRotation_0(): void {
        parent::nextRotation_0();
        $this->updateImage_0();
    }
    public function previousRotation_0(): void {
        parent::previousRotation_0();
        $this->updateImage_0();
    }
    public function updateImage_0(): void {
        $this->imageRotationUtil->rotateImage_3($this->originalImageArray->a[0], $this->twoImages->a[$this->bufferedImageIndex], \JR::i32($this->angleInfo->getAngle_0() + 90));
        $this->alphaProcessor->updateAlpha_5($this->imageModifierUtil, \javax\microedition\lcdui\NullImage::$NULL_IMAGE, $this->twoImages->a[$this->bufferedImageIndex], 0, $this->alphaP);
        $this->setColorProcessor->updateColor_5($this->imageModifierUtil, \javax\microedition\lcdui\NullImage::$NULL_IMAGE, $this->twoImages->a[$this->bufferedImageIndex], 0, $this->basicColor);
        $this->changeColorProcessor->updateColor_5($this->imageModifierUtil, \javax\microedition\lcdui\NullImage::$NULL_IMAGE, $this->twoImages->a[$this->bufferedImageIndex], 0, $this->changeBasicColorP);
        $this->swap_0();
    }
    public function setFrame_1(int $index): void {
        parent::setFrame_1($index);
        $this->updateImage_0();
    }
    public function swap_0(): void {
        $this->imageToShow = $this->twoImages->a[$this->bufferedImageIndex];
        if (($this->bufferedImageIndex == 0)) {
            $this->bufferedImageIndex = 1;
        } else {
            $this->bufferedImageIndex = 0;
        }
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $graphics->drawImage_4($this->imageToShow, $x, $y, $this->anchor);
    }
    public function close_0(): void {
        parent::close_0();
        $disposalUtil = \org\allbinary\DisposalUtil::getInstance_0();
        $size2 = \JR::alen($this->twoImages);
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->twoImages->a[$index]);
        }
        $size = \JR::alen($this->originalImageArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->originalImageArray->a[$index]);
        }
        $disposalUtil->disposeImage_1($this->realOriginalImage);
        $disposalUtil->disposeImage_1($this->imageToShow);
    }
    public function finalize_0(): void {
        parent::finalize_0();
        $disposalUtil = \org\allbinary\DisposalUtil::getInstance_0();
        $size2 = \JR::alen($this->twoImages);
        $index = 0;
        for (; ($index < $size2); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->twoImages->a[$index]);
        }
        $size = \JR::alen($this->originalImageArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $disposalUtil->disposeImage_1($this->originalImageArray->a[$index]);
        }
        $disposalUtil->disposeImage_1($this->realOriginalImage);
        $disposalUtil->disposeImage_1($this->imageToShow);
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryJ2SEImageRotationAnimation(): void {
    \org\allbinary\animation\image\AllBinaryJ2SEImageRotationAnimation::jclinit();
}

