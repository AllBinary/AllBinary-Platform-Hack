// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageJ2MEScaleUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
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
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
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
        $originalPlayNImage = \JR::nul();
        if ($image->isMutable_0()) {
            $originalHTMLImage = $image;
            $originalPlayNImage = $originalHTMLImage->getImage_0();
        } else {
            $originalHTMLImage = $image;
            $originalPlayNImage = $originalHTMLImage->getImage_0();
        }
        $scaledImage = \javax\microedition\lcdui\Image::createImageWH_2($width, $height);
        $htmlImage = $scaledImage;
        $scaledPlayNImage = $htmlImage->getImage_0();
        $canvas = (\playn\core\PlayN::getInstance_0()->graphics_0())->get_1($scaledPlayNImage);
        $canvas->drawScale_9($originalPlayNImage, 0, 0, $scaledImage->getWidth_0(), $scaledImage->getHeight_0(), 0, 0, $image->getWidth_0(), $image->getHeight_0());
        return $scaledImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageJ2MEScaleUtil(): void {
    \org\allbinary\media\image\ImageJ2MEScaleUtil::jclinit();
}

