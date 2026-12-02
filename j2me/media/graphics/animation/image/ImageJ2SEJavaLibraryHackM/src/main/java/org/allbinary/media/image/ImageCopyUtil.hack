// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageCopyUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $imageUtil = null;
    public dynamic $imageCreationUtil = null;
    public int $anchor = 0;
    public static bool $jci_ImageCopyUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ImageCopyUtil) {
            return;
        }
        self::$jci_ImageCopyUtil = true;
        self::$instance = (new \org\allbinary\media\image\ImageCopyUtil())->jinit_ImageCopyUtil_0();
    }

    public function initFields_ImageCopyUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->imageUtil = \org\allbinary\media\image\ImageUtil::getInstance_0();
        $this->imageCreationUtil = \org\allbinary\media\image\ImageCreationUtil::getInstance_0();
        $this->anchor = \org\allbinary\graphics\Anchor::$TOP_LEFT;
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_ImageCopyUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageCopyUtil();
        return $this;
    }
    public function createImageForRotation_1(dynamic $originalImage): dynamic {
        return $this->createImage_1($originalImage);
    }
    public function createImage_1(dynamic $originalImage): dynamic {
        $image = $this->imageCreationUtil->createImageWH_2($originalImage->getWidth_0(), $originalImage->getHeight_0());
        if ($image->isMutable_0()) {
            $image->getGraphics_0()->drawImage_4($originalImage, 0, 0, $this->anchor);
            return $image;
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Mutable'));
        }
    }
    public function createImageScale_3(dynamic $originalImage, num $canvasScale, bool $resize): dynamic {
        $newWidth = \JR::d2i((\JR::f32(\JR::f32($originalImage->getWidth_0()) * $canvasScale)));
        $newHeight = \JR::d2i((\JR::f32(\JR::f32($originalImage->getHeight_0()) * $canvasScale)));
        if ($resize) {
            if (($newWidth < $newHeight)) {
                $newWidth = $newHeight;
            }
            if (($newHeight < $newWidth)) {
                $newHeight = $newWidth;
            }
        }
        $originalBufferedImage = $this->imageUtil->getBufferedImage_1($originalImage);
        $bufferedImage = $this->imageUtil->createBufferedImageWithLargerCanvas_3($originalBufferedImage, $newWidth, $newHeight);
        $image = (new \org\microemu\device\j2se\J2SEImmutableImage())->jinit_J2SEImmutableImage_1($bufferedImage);
        return $image;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageCopyUtil(): void {
    \org\allbinary\media\image\ImageCopyUtil::jclinit();
}

