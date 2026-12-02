// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageScaleUtil extends \java\lang\Object_ {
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
        return $originalImage;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageScaleUtil(): void {
    \org\allbinary\media\image\ImageScaleUtil::jclinit();
}

