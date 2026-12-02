// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\search\website;

class BasicAdvertisementWebsite extends \java\lang\Object_ implements \org\allbinary\business\advertisement\search\website\AdvertisementWebsiteInterface {
    public dynamic $websiteId = null;
    public static bool $jci_BasicAdvertisementWebsite = false;

    public static function jclinit(): void {
        if (self::$jci_BasicAdvertisementWebsite) {
            return;
        }
        self::$jci_BasicAdvertisementWebsite = true;
    }

    public function initFields_BasicAdvertisementWebsite(): this {
        return $this;
    }
    public function jinit_BasicAdvertisementWebsite_1(dynamic $websiteId): this {
        $this->jinit_Object_0();
        $this->initFields_BasicAdvertisementWebsite();
        $this->websiteId = $websiteId;
        return $this;
    }
    public function toString_0(): dynamic {
        return $this->websiteId;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicAdvertisementWebsite(): void {
    \org\allbinary\business\advertisement\search\website\BasicAdvertisementWebsite::jclinit();
}

