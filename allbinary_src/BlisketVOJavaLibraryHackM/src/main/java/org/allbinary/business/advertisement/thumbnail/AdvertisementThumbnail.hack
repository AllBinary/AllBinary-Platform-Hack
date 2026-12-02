// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\thumbnail;

class AdvertisementThumbnail extends \java\lang\Object_ implements \org\allbinary\business\advertisement\thumbnail\AdvertisementThumbnailInterface {
    public dynamic $imageFileName = null;
    public dynamic $imageUrl = null;
    public dynamic $constraint = null;
    public static bool $jci_AdvertisementThumbnail = false;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementThumbnail) {
            return;
        }
        self::$jci_AdvertisementThumbnail = true;
    }

    public function initFields_AdvertisementThumbnail(): this {
        return $this;
    }
    public function jinit_AdvertisementThumbnail_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementThumbnail();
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
function jclinit_AdvertisementThumbnail(): void {
    \org\allbinary\business\advertisement\thumbnail\AdvertisementThumbnail::jclinit();
}

