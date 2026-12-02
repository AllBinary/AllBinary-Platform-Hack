// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageRotationUtil extends \java\lang\Object_ {
    public dynamic $playnUtil = null;
    public static bool $jci_ImageRotationUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageRotationUtil) {
            return;
        }
        self::$jci_ImageRotationUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageRotationUtil())->jinit_ImageRotationUtil_0();
    }

    public function initFields_ImageRotationUtil(): this {
        $this->playnUtil = \playn\html\HTMLPlaynUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageRotationUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageRotationUtil();
        return $this;
    }
    public function rotateImage_3(dynamic $originalImage, dynamic $image, int $totalAngle): dynamic {
        if ($image->isMutable_0()) {
            $htmlImage = $image;
            $canvasImage = $htmlImage->getImage_0();
            $canvas = $this->playnUtil->getCanvas_1($canvasImage);
            $canvas->save_0();
            $canvas->clear_0();
            $canvas->translate_2(\JR::idiv($originalImage->getWidth_0(), 2), \JR::idiv($originalImage->getHeight_0(), 2));
            $image2 = $this->rotateImageCanvasSurface_4($originalImage, $image, $canvas, $totalAngle);
            $this->drawImage_3($originalImage, $image, $canvas);
            $canvas->restore_0();
            return $image2;
        } else {
            return null;
        }
    }
    public function rotateImageCanvasSurfaceClear_4(dynamic $originalImage, dynamic $image, dynamic $canvasSurface, int $totalAngle): dynamic {
        if ($image->isMutable_0()) {
            $canvasSurface->translate_2(\JR::idiv(\JR::i32(-$originalImage->getWidth_0()), 2), \JR::idiv(\JR::i32(-$originalImage->getHeight_0()), 2));
            $canvasSurface->clear_0();
            $canvasSurface->translate_2(\JR::idiv($originalImage->getWidth_0(), 2), \JR::idiv($originalImage->getHeight_0(), 2));
            return $this->rotateImageCanvasSurface_4($originalImage, $image, $canvasSurface, $totalAngle);
        } else {
            return null;
        }
    }
    public function rotateImageCanvasSurface_4(dynamic $originalImage, dynamic $image, dynamic $canvasSurface, int $totalAngle): dynamic {
        if ($image->isMutable_0()) {
            $canvasSurface->rotate_1(\JR::f32(\java\lang\Math::toRadians_1($totalAngle)));
            return $image;
        } else {
            return null;
        }
    }
    public function drawImage_3(dynamic $originalImage, dynamic $image, dynamic $canvasSurface): void {
        $originalPlayNImage = \JR::nul();
        if ($originalImage->isMutable_0()) {
            $originalHTMLImage = $originalImage;
            $originalPlayNImage = $originalHTMLImage->getImage_0();
        } else {
            $originalHTMLImage = $originalImage;
            $originalPlayNImage = $originalHTMLImage->getImage_0();
        }
        $canvasSurface->draw_3($originalPlayNImage, \JR::idiv(\JR::i32(-$originalImage->getWidth_0()), 2), \JR::idiv(\JR::i32(-$originalImage->getHeight_0()), 2));
    }
    public function createRotatedImage_2(dynamic $originalImage, int $rotationInDegrees): dynamic {
        $image = \org\allbinary\media\image\ImageCreationUtil::getInstance_0()->createImageWH_2($originalImage->getWidth_0(), $originalImage->getHeight_0());
        $rotatedImage = $this->rotateImage_3($originalImage, $image, $rotationInDegrees);
        if (($rotatedImage === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Mutable'));
        }
        return $rotatedImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageRotationUtil(): void {
    \org\allbinary\media\image\ImageRotationUtil::jclinit();
}

