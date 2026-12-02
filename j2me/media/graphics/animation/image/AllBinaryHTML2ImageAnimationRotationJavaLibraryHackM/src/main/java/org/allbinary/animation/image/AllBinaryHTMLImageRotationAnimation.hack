// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class AllBinaryHTMLImageRotationAnimation extends \org\allbinary\animation\image\ImageBaseRotationAnimation {
    public dynamic $imageRotationUtil = null;
    public dynamic $imageModifierUtil = null;
    public dynamic $originalImage = null;
    public dynamic $twoImages = null;
    public dynamic $canvasSurfaceArray = null;
    public dynamic $imageToShow = null;
    public int $bufferedImageIndex = 0;
    public dynamic $alphaProcessor = null;
    public static bool $jci_AllBinaryHTMLImageRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_AllBinaryHTMLImageRotationAnimation) {
            return;
        }
        self::$jci_AllBinaryHTMLImageRotationAnimation = true;
    }

    public function initFields_AllBinaryHTMLImageRotationAnimation(): this {
        $this->imageRotationUtil = \org\allbinary\media\image\ImageRotationUtil::getInstance_0();
        $this->imageModifierUtil = \org\allbinary\media\image\ImageModifierUtil::getInstanceOrCreate_0();
        $this->twoImages = \JR::newArray(2, null);
        $this->canvasSurfaceArray = \JR::newArray(2, null);
        $this->alphaProcessor = \org\allbinary\animation\image\AlphaBaseProcessor::getInstance_0();
        return $this;
    }
    public function jinit_AllBinaryHTMLImageRotationAnimation_5(dynamic $originalImage, dynamic $image, dynamic $angleInfo, int $totalAngle, dynamic $animationBehavior): this {
        $this->jinit_ImageBaseRotationAnimation_4($image, $angleInfo, $totalAngle, $animationBehavior);
        $this->initFields_AllBinaryHTMLImageRotationAnimation();
        $this->originalImage = $originalImage;
        $this->imageToShow = $image;
        $this->twoImages->a[0] = $image;
        $this->twoImages->a[1] = \org\allbinary\media\image\ImageCopyUtil::getInstance_0()->createImage_1($image);
        $this->canvasSurfaceArray->a[0] = $this->getCanvasSurface_1($this->twoImages->a[0]);
        $this->canvasSurfaceArray->a[1] = $this->getCanvasSurface_1($this->twoImages->a[1]);
        return $this;
    }
    public function getCanvasSurface_1(dynamic $image): dynamic {
        $htmlImage = $image;
        $canvasImage = $htmlImage->getImage_0();
        $playN = \playn\core\PlayN::getInstance_0();
        $htmlGraphics = $playN->graphics_0();
        $canvas = $htmlGraphics->get_1($canvasImage);
        $canvas->translate_2(\JR::idiv($this->originalImage->getWidth_0(), 2), \JR::idiv($this->originalImage->getHeight_0(), 2));
        return $canvas;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $changed = false;
        if ((($this->getBasicColorP_0() === null) || (\JV::intValue_0($this->getBasicColorP_0()) != $basicColor->intValue_0()))) {
            $changed = true;
        }
        parent::setBasicColorP_1($basicColor);
        if ($changed) {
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
    public function nextRotation_0(): void {
        parent::nextRotation_0();
        $this->updateImage_0();
    }
    public function previousRotation_0(): void {
        parent::previousRotation_0();
        $this->updateImage_0();
    }
    public function updateImage_0(): void {
        $canvasSurface = $this->canvasSurfaceArray->a[$this->bufferedImageIndex];
        $canvasSurface->save_0();
        $this->imageRotationUtil->rotateImageCanvasSurfaceClear_4($this->originalImage, $this->twoImages->a[$this->bufferedImageIndex], $canvasSurface, \JR::i32($this->angleInfo->getAngle_0() + 90));
        $this->alphaProcessor->setAlpha_4($this->imageModifierUtil, $this->originalImage, $this->twoImages->a[$this->bufferedImageIndex], $this->alphaP);
        $this->imageRotationUtil->drawImage_3($this->originalImage, $this->imageToShow, $canvasSurface);
        $canvasSurface->restore_0();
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
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryHTMLImageRotationAnimation(): void {
    \org\allbinary\animation\image\AllBinaryHTMLImageRotationAnimation::jclinit();
}

