// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageModifierUtil extends \java\lang\Object_ {
    public dynamic $imageUtil = null;
    public dynamic $colorArray = null;
    public static bool $jci_ImageModifierUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageModifierUtil) {
            return;
        }
        self::$jci_ImageModifierUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageModifierUtil())->jinit_ImageModifierUtil_0();
    }

    public function initFields_ImageModifierUtil(): this {
        $this->imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
        $this->colorArray = \JR::newArray(1, 0);
        return $this;
    }

    public function jinit_ImageModifierUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageModifierUtil();
        return $this;
    }
    public static function getInstanceOrCreate_0(): dynamic {
        return self::$instance;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
    }
    public function setColor_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, dynamic $basicColor): void {
        $newBufferedImage = $this->imageUtil->getBufferedImage_1($image);
        $r = $basicColor->red;
        $g = $basicColor->green;
        $b = $basicColor->blue;
        $width = $image->getWidth_0();
        $height = $image->getHeight_0();
        $colorModel = \JR::nul();
        $dataElements = \JR::nul();
        $ax = 0;
        $rx = 0;
        $gx = 0;
        $bx = 0;
        $index = 0;
        for (; ($index < $width); $index = \JR::i32($index + 1)) {
            $index2 = 0;
            for (; ($index2 < $height); $index2 = \JR::i32($index2 + 1)) {
                $colorModel = $newBufferedImage->getColorModel_0();
                $dataElements = $newBufferedImage->getRaster_0()->getDataElements_3($index, $index2, null);
                $ax = $colorModel->getAlpha_1($dataElements);
                $rx = $colorModel->getRed_1($dataElements);
                $gx = $colorModel->getGreen_1($dataElements);
                $bx = $colorModel->getBlue_1($dataElements);
                if (((($rx != 0) || ($gx != 0)) || ($bx != 0))) {
                    $newBufferedImage->setRGB_3($index, $index2, ((((\JR::shl($ax, 24)) | (\JR::shl($r, 16))) | (\JR::shl($g, 8))) | ($b)));
                }
            }
        }
    }
    public function changeColor_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, dynamic $basicColor): void {
        $newBufferedImage = $this->imageUtil->getBufferedImage_1($image);
        $MAX = 255.0;
        $r = \JR::f32(\JR::ddiv((\JR::f32($basicColor->red)), $MAX));
        $g = \JR::f32(\JR::ddiv((\JR::f32($basicColor->green)), $MAX));
        $b = \JR::f32(\JR::ddiv((\JR::f32($basicColor->blue)), $MAX));
        $width = $image->getWidth_0();
        $height = $image->getHeight_0();
        $colorModel = \JR::nul();
        $dataElements = \JR::nul();
        $ax = 0;
        $rx = 0;
        $gx = 0;
        $bx = 0;
        $index = 0;
        for (; ($index < $width); $index = \JR::i32($index + 1)) {
            $index2 = 0;
            for (; ($index2 < $height); $index2 = \JR::i32($index2 + 1)) {
                $colorModel = $newBufferedImage->getColorModel_0();
                $dataElements = $newBufferedImage->getRaster_0()->getDataElements_3($index, $index2, null);
                $ax = $colorModel->getAlpha_1($dataElements);
                $rx = $colorModel->getRed_1($dataElements);
                $gx = $colorModel->getGreen_1($dataElements);
                $bx = $colorModel->getBlue_1($dataElements);
                $rx = \JR::d2i(\JR::f32($rx * $r));
                $gx = \JR::d2i(\JR::f32($gx * $g));
                $bx = \JR::d2i(\JR::f32($bx * $b));
                $newBufferedImage->setRGB_3($index, $index2, ((((\JR::shl($ax, 24)) | (\JR::shl($rx, 16))) | (\JR::shl($gx, 8))) | ($bx)));
            }
        }
    }
    public function setAlpha_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, int $alphaInt): void {
        $alpha = \JR::i8($alphaInt);
        $newBufferedImage = $this->imageUtil->getBufferedImage_1($image);
        $width = $image->getWidth_0();
        $height = $image->getHeight_0();
        $raster = $newBufferedImage->getAlphaRaster_0();
        $index = 0;
        for (; ($index < $width); $index = \JR::i32($index + 1)) {
            $index2 = 0;
            for (; ($index2 < $height); $index2 = \JR::i32($index2 + 1)) {
                $raster->getPixel_3($index, $index2, $this->colorArray);
                $this->colorArray->a[0] = ($alpha & $this->colorArray->a[0]);
                $raster->setPixel_3($index, $index2, $this->colorArray);
            }
        }
    }
    public function getImageArray_1(dynamic $originalImageArray): dynamic {
        try {
            $newImageArray = \JR::newArray(\JR::alen($originalImageArray), null);
            $size = \JR::alen($newImageArray);
            $originalImage = \JR::nul();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $originalImage = $originalImageArray->a[$index];
                $image = \org\allbinary\media\image\ImageCreationUtil::getInstance_0()->createImageWH_2($originalImage->getWidth_0(), $originalImage->getHeight_0());
                $image->getGraphics_0()->drawImage_4($originalImage, 0, 0, \org\allbinary\graphics\Anchor::$TOP_LEFT);
                $newImageArray->a[$index] = $image;
            }
            return $newImageArray;
        } catch (\Throwable $jxN75009) {
            $jcN75009 = \JR::caught($jxN75009);
            if (($jcN75009 is \java\lang\Exception)) {
                $e = $jcN75009;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, 'getImageArray', $e);
            return $originalImageArray;
            } else {
                throw $jxN75009;
            }
        }
    }
    public function handleImage_3(dynamic $imageArray, int $index, dynamic $image): void {
    }
    public function reset_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageModifierUtil(): void {
    \org\allbinary\media\image\ImageModifierUtil::jclinit();
}

