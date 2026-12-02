// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\campaign;

class AdvertisementCampaign extends \java\lang\Object_ implements \org\allbinary\business\advertisement\campaign\AdvertisementCampaignInterface {
    public dynamic $hashMap = null;
    public static bool $jci_AdvertisementCampaign = false;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementCampaign) {
            return;
        }
        self::$jci_AdvertisementCampaign = true;
    }

    public function initFields_AdvertisementCampaign(): this {
        return $this;
    }
    public function jinit_AdvertisementCampaign_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementCampaign();
        $this->hashMap = $hashMap;
        return $this;
    }
    public function getComponent_0(): dynamic {
        return null;
    }
    public function getName_0(): dynamic {
        return $this->hashMap->get_1(\org\allbinary\business\advertisement\campaign\AdvertisementCampaignData::getInstance_0()->NAME);
    }
    public function setComponentName_1(dynamic $name): void {
        $this->hashMap->put_2(\org\allbinary\business\DynamicObjectData::$NAME, $name);
    }
    public function setName_1(dynamic $name): void {
        $this->hashMap->put_2(\org\allbinary\business\advertisement\campaign\AdvertisementCampaignData::getInstance_0()->NAME, $name);
    }
    public function search_1(dynamic $advertisementSearchInterface): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementCampaign(): void {
    \org\allbinary\business\advertisement\campaign\AdvertisementCampaign::jclinit();
}

