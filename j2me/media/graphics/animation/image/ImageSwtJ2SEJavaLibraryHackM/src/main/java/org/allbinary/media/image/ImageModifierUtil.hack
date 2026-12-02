// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageModifierUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $imageCopyUtil = null;
    public dynamic $features = null;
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
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->imageCopyUtil = \org\allbinary\media\image\ImageCopyUtil::getInstance_0();
        $this->features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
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
        $newBufferedImage = \JR::nul();
        if ($image->isMutable_0()) {
            $swtImage = $image;
            $newBufferedImage = $swtImage->getImage_0();
        } else {
            $swtImage = $image;
            $newBufferedImage = $swtImage->getImage_0();
        }
        $r = $basicColor->red;
        $g = $basicColor->green;
        $b = $basicColor->blue;
        $width = $image->getWidth_0();
        $height = $image->getHeight_0();
        $imageData = $newBufferedImage->getImageData_0();
        if (($imageData->depth == 24)) {
            $rx = 0;
            $gx = 0;
            $bx = 0;
            $index3 = 0;
            $index = 0;
            for (; ($index < $width); $index = \JR::i32($index + 1)) {
                $index2 = 0;
                for (; ($index2 < $height); $index2 = \JR::i32($index2 + 1)) {
                    $index3 = \JR::i32((\JR::i32($index2 * $imageData->bytesPerLine)) + (\JR::i32($index * 4)));
                    $rx = \JR::shl((\JR::bitop('BINARY_AND', $imageData->data->a[$index3], 0xFF)), 16);
                    $gx = \JR::shl((\JR::bitop('BINARY_AND', $imageData->data->a[\JR::i32($index3 + 1)], 0xFF)), 8);
                    $bx = (\JR::bitop('BINARY_AND', $imageData->data->a[\JR::i32($index3 + 2)], 0xFF));
                    if (((($rx != 0) || ($gx != 0)) || ($bx != 0))) {
                        $imageData->data->a[$index3] = \JR::i8($r);
                        $imageData->data->a[\JR::i32($index3 + 1)] = \JR::i8($g);
                        $imageData->data->a[\JR::i32($index3 + 2)] = \JR::i8($b);
                    }
                }
            }
        }
    }
    public function changeColor_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, dynamic $basicColor): void {
        if ($this->features->isFeature_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL)) {
            if (($image->getType_0() >= \org\allbinary\image\opengles\OpenGLESImage::$TYPE)) {
                $openGLESImage = \org\allbinary\media\image\SwtOpenGLESImageBridge::getOpenGLESImage_1($image);
                $openGLESImage->imageProcessor = \org\allbinary\image\opengles\ModifierOpenGLESImageProcessor::getInstance_0();
                $openGLESImage->openGLESImageProperties->redf = $basicColor->getRedComponent_0();
                $openGLESImage->openGLESImageProperties->greenf = $basicColor->getGreenComponent_0();
                $openGLESImage->openGLESImageProperties->bluef = $basicColor->getBlueComponent_0();
                return;
            }
        }
        $newBufferedImage = \JR::nul();
        if ($image->isMutable_0()) {
            $swtImage = $image;
            $newBufferedImage = $swtImage->getImage_0();
        } else {
            $swtImage = $image;
            $newBufferedImage = $swtImage->getImage_0();
        }
        $MAX = 255.0;
        $r = \JR::f32(\JR::ddiv((\JR::f32($basicColor->red)), $MAX));
        $g = \JR::f32(\JR::ddiv((\JR::f32($basicColor->green)), $MAX));
        $b = \JR::f32(\JR::ddiv((\JR::f32($basicColor->blue)), $MAX));
        $rx = 0;
        $gx = 0;
        $bx = 0;
        $imageData = $newBufferedImage->getImageData_0();
        if (($imageData->depth == 24)) {
            $size = \JR::alen($imageData->data);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 4)) {
                $rx = \JR::shl((\JR::bitop('BINARY_AND', $imageData->data->a[$index], 0xFF)), 16);
                $gx = \JR::shl((\JR::bitop('BINARY_AND', $imageData->data->a[\JR::i32($index + 1)], 0xFF)), 8);
                $bx = (\JR::bitop('BINARY_AND', $imageData->data->a[\JR::i32($index + 2)], 0xFF));
                $rx = \JR::d2i(\JR::f32($rx * $r));
                $gx = \JR::d2i(\JR::f32($gx * $g));
                $bx = \JR::d2i(\JR::f32($bx * $b));
                $imageData->data->a[$index] = \JR::i8($rx);
                $imageData->data->a[\JR::i32($index + 1)] = \JR::i8($gx);
                $imageData->data->a[\JR::i32($index + 2)] = \JR::i8($bx);
            }
        }
    }
    public function setAlpha_4(dynamic $unusedOriginalImage, dynamic $image, int $imageIndex, int $alphaInt): void {
        if ($this->features->isFeature_1(\org\allbinary\graphics\opengles\OpenGLFeatureFactory::getInstance_0()->OPENGL)) {
            if (($image->getType_0() >= \org\allbinary\image\opengles\OpenGLESImage::$TYPE)) {
                $openGLESImage = \org\allbinary\media\image\SwtOpenGLESImageBridge::getOpenGLESImage_1($image);
                $openGLESImage->imageProcessor = \org\allbinary\image\opengles\ModifierOpenGLESImageProcessor::getInstance_0();
                $openGLESImage->openGLESImageProperties->alphaf = \JR::f32(\JR::ddiv((\JR::f32($alphaInt)), \JR::f32(255.0)));
                return;
            }
        }
        $this->setAlphaSWT_2($image, $alphaInt);
    }
    public function setAlphaSWT_2(dynamic $image, int $alphaInt): void {
        $alpha = \JR::i8($alphaInt);
        $newBufferedImage = \JR::nul();
        if ($image->isMutable_0()) {
            $swtImage = $image;
            $newBufferedImage = $swtImage->getImage_0();
        } else {
            $swtImage = $image;
            $newBufferedImage = $swtImage->getImage_0();
        }
        $newBufferedImage->getImageData_0()->alpha = $alpha;
    }
    public function getImageArray_1(dynamic $originalImageArray): dynamic {
        try {
            $newImageArray = \JR::newArray(\JR::alen($originalImageArray), null);
            $size = \JR::alen($newImageArray);
            $originalImage = \JR::nul();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $originalImage = $originalImageArray->a[$index];
                $image = $this->imageCopyUtil->createImage_1($originalImage);
                $newImageArray->a[$index] = $image;
            }
            return $newImageArray;
        } catch (\Throwable $jxN78411) {
            $jcN78411 = \JR::caught($jxN78411);
            if (($jcN78411 is \java\lang\Exception)) {
                $e = $jcN78411;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($commonStrings->EXCEPTION, $this, 'getImageArray', $e);
            return $originalImageArray;
            } else {
                throw $jxN78411;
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

