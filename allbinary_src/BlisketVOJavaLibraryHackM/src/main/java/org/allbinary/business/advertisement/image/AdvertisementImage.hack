// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\image;

class AdvertisementImage extends \java\lang\Object_ implements \org\allbinary\business\advertisement\image\AdvertisementImageInterface {
    public dynamic $imageFileName = null;
    public dynamic $imageUrl = null;
    public dynamic $constraint = null;
    public static bool $jci_AdvertisementImage = false;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementImage) {
            return;
        }
        self::$jci_AdvertisementImage = true;
    }

    public function initFields_AdvertisementImage(): this {
        return $this;
    }
    public function jinit_AdvertisementImage_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementImage();
        return $this;
    }
    public function getFileName_0(): dynamic {
        return $this->imageFileName;
    }
    public function getUrl_0(): dynamic {
        return $this->imageUrl;
    }
    public function getTwoDimensionalConstraint_0(): dynamic {
        return $this->constraint;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementImage(): void {
    \org\allbinary\business\advertisement\image\AdvertisementImage::jclinit();
}

