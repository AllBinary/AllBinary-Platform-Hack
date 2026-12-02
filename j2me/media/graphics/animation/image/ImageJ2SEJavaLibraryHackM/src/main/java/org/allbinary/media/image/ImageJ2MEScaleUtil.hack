// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageJ2MEScaleUtil extends \java\lang\Object_ {
    public static bool $jci_ImageJ2MEScaleUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageJ2MEScaleUtil) {
            return;
        }
        self::$jci_ImageJ2MEScaleUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageJ2MEScaleUtil())->jinit_ImageJ2MEScaleUtil_0();
    }

    public function initFields_ImageJ2MEScaleUtil(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageJ2MEScaleUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageJ2MEScaleUtil();
        return $this;
    }
    public function scaleArray_3(dynamic $images, int $width, int $height): dynamic {
        $scaledImages = \JR::newArray(\JR::alen($images), null);
        $index = \JR::alen($images);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $scaledImages->a[$index] = $this->scale_3($images->a[$index], $width, $height);
        }
        return $scaledImages;
    }
    public function scale_3(dynamic $image, int $width, int $height): dynamic {
        $sourceWidth = $image->getWidth_0();
        $sourceHeight = $image->getHeight_0();
        $originalData = \JR::newArray(\JR::i32($image->getWidth_0() * $image->getHeight_0()), 0);
        $image->getRGB_7($originalData, 0, $image->getWidth_0(), 0, 0, $image->getWidth_0(), $image->getHeight_0());
        $scaledData = \JR::newArray(\JR::i32($width * $height), 0);
        $heightRatioFactor = \JR::idiv((\JR::i32(8 * $sourceHeight)), $height);
        $widthRatioFactor = \JR::idiv((\JR::i32(8 * $sourceWidth)), $width);
        $scaledIndex = \JR::i32(\JR::alen($scaledData) - 1);
        $dx = 0;
        $dy = 0;
        $index = $height;
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $dy = \JR::shr((\JR::i32($index * $heightRatioFactor)), 3);
            $index2 = $width;
            for (; (\JR::preIncI(inout $index2, -1, 'INT') >= 0); ) {
                $dx = \JR::shr((\JR::i32($index2 * $widthRatioFactor)), 3);
                $scaledData->a[\JR::postIncI(inout $scaledIndex, -1, 'INT')] = $originalData->a[\JR::i32((\JR::i32($sourceWidth * $dy)) + $dx)];
            }
        }
        $scaledImage = \javax\microedition\lcdui\Image::createRGBImage_4($scaledData, $width, $height, true);
        return $scaledImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageJ2MEScaleUtil(): void {
    \org\allbinary\media\image\ImageJ2MEScaleUtil::jclinit();
}

