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
        $scaledImage = \org\allbinary\media\image\ImageCopyUtil::getInstance_0()->createImageWH_4($image, $width, $height, true);
        return $scaledImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageJ2MEScaleUtil(): void {
    \org\allbinary\media\image\ImageJ2MEScaleUtil::jclinit();
}

