// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageScaleUtil extends \java\lang\Object_ {
    public dynamic $imageUtil = null;
    public dynamic $imageJ2SEUtil = null;
    public dynamic $imageCreationUtil = null;
    public static bool $jci_ImageScaleUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageScaleUtil) {
            return;
        }
        self::$jci_ImageScaleUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageScaleUtil())->jinit_ImageScaleUtil_0();
    }

    public function initFields_ImageScaleUtil(): this {
        $this->imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
        $this->imageJ2SEUtil = \org\allbinary\media\image\ImageJ2SEUtil::getInstance_0();
        $this->imageCreationUtil = \org\allbinary\media\image\ImageCreationUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageScaleUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageScaleUtil();
        return $this;
    }
    public function createImage2_7(dynamic $imageCache, dynamic $originalImage, num $scaleNominatorX, num $scaleDenominatorX, num $scaleNominatorY, num $scaleDenominatorY, bool $cached): dynamic {
        return $this->createImage3_8($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, true);
    }
    public function createImage3_8(dynamic $imageCache, dynamic $originalImage, num $scaleNominatorX, num $scaleDenominatorX, num $scaleNominatorY, num $scaleDenominatorY, bool $cached, bool $mutable): dynamic {
        $width = $originalImage->getWidth_0();
        $height = $originalImage->getHeight_0();
        $scaleX = \JR::f32(\JR::ddiv($scaleNominatorX, $scaleDenominatorX));
        $scaleY = \JR::f32(\JR::ddiv($scaleNominatorY, $scaleDenominatorY));
        $image = \JR::nul();
        if ($cached) {
            $image = $imageCache->get_3(\JR::getClass($this)->getName_0(), \JR::d2i((\JR::f32(\JR::f32($width) * $scaleX))), \JR::d2i((\JR::f32(\JR::f32($height) * $scaleY))));
        } else {
            $image = $imageCache->get_3('createImage', \JR::d2i((\JR::f32(\JR::f32($width) * $scaleX))), \JR::d2i((\JR::f32(\JR::f32($height) * $scaleY))));
        }
        $this->scale_5($originalImage, $image, $scaleX, $scaleY, true);
        return $image;
    }
    public function scale2_8(dynamic $originalImage, dynamic $originalImageArray, dynamic $ximageToShowArray, int $unused, num $scaleX, num $scaleY, num $maxScaleX, num $maxScaleY): void {
        if (((\JR::f32($maxScaleX * \JR::f32($originalImage->getWidth_0())) > \JR::f32($originalImageArray->a[0]->getWidth_0())) || (\JR::f32($maxScaleY * \JR::f32($originalImage->getHeight_0())) > \JR::f32($originalImageArray->a[0]->getHeight_0())))) {
            $originalImageArray->a[0] = $this->imageCreationUtil->createImage_4($originalImage->getWidth_0(), $originalImage->getHeight_0(), $maxScaleX, $maxScaleY);
        }
        $this->scale_5($originalImage, $originalImageArray->a[0], $scaleX, $scaleY, false);
    }
    public function scale_5(dynamic $originalImage, dynamic $newMaxSizeImage, num $scaleX, num $scaleY, bool $clear): void {
        $bufferedImage = $this->imageUtil->getBufferedImage_1($originalImage);
        $newBufferedImage = $this->imageUtil->getBufferedImage_1($newMaxSizeImage);
        $at = \java\awt\geom\AffineTransform::getScaleInstance_2($scaleX, $scaleY);
        $g = $newBufferedImage->createGraphics_0();
        if ($clear) {
            $g->setBackground_1($this->imageJ2SEUtil->TRANSPARENT_COLOR);
            $g->clearRect_4(0, 0, $newBufferedImage->getWidth_0(), $newBufferedImage->getHeight_0());
        }
        $g->drawRenderedImage_2($bufferedImage, $at);
        $g->dispose_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageScaleUtil(): void {
    \org\allbinary\media\image\ImageScaleUtil::jclinit();
}

