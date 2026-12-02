// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageScaleUtil extends \java\lang\Object_ {
    public dynamic $playnUtil = null;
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
        $this->playnUtil = \playn\html\HTMLPlaynUtil::getInstance_0();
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
        $scaleX = \JR::f32(\JR::ddiv($scaleNominatorX, $scaleDenominatorX));
        $scaleY = \JR::f32(\JR::ddiv($scaleNominatorY, $scaleDenominatorY));
        return $this->createImage_5($imageCache, $originalImage, $scaleX, $scaleY, $cached);
    }
    public function createImage_5(dynamic $imageCache, dynamic $originalImage, num $scaleX, num $scaleY, bool $cached): dynamic {
        return $this->createImageInternal_3($originalImage, $scaleX, $scaleY);
    }
    public function createImageInternal_3(dynamic $originalImage, num $scaleX, num $scaleY): dynamic {
        $image = \org\allbinary\media\image\ImageCreationUtil::getInstance_0()->createImageWH_2(\JR::d2i((\JR::f32(\JR::f32($originalImage->getWidth_0()) * $scaleX))), \JR::d2i((\JR::f32(\JR::f32($originalImage->getHeight_0()) * $scaleY))));
        if ($image->isMutable_0()) {
            $originalPlayNImage = \JR::nul();
            if ($originalImage->isMutable_0()) {
                $originalHTMLImage = $originalImage;
                $originalPlayNImage = $originalHTMLImage->getImage_0();
            } else {
                $originalHTMLImage = $originalImage;
                $originalPlayNImage = $originalHTMLImage->getImage_0();
            }
            $htmlImage = $image;
            $canvasImage = $htmlImage->getImage_0();
            $canvas = $this->playnUtil->getCanvas_1($canvasImage);
            $canvas->drawScale_9($originalPlayNImage, 0, 0, $image->getWidth_0(), $image->getHeight_0(), 0, 0, $originalImage->getWidth_0(), $originalImage->getHeight_0());
            return $image;
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Not Mutable'));
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageScaleUtil(): void {
    \org\allbinary\media\image\ImageScaleUtil::jclinit();
}

