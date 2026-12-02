// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\campaign;

class AdvertisementCampaigns extends \java\lang\Object_ implements \org\allbinary\business\advertisement\campaign\AdvertisementCampaignsInterface {
    public dynamic $advertisementsVector = null;
    public static bool $jci_AdvertisementCampaigns = false;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementCampaigns) {
            return;
        }
        self::$jci_AdvertisementCampaigns = true;
    }

    public function initFields_AdvertisementCampaigns(): this {
        return $this;
    }
    public function jinit_AdvertisementCampaigns_1(dynamic $vector): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementCampaigns();
        $this->advertisementsVector = $this->advertisementsVector;
        return $this;
    }
    public function add_1(dynamic $advertisementInterface): void {
        $this->advertisementsVector->add_1($advertisementInterface);
    }
    public function get_1(int $index): dynamic {
        return $this->advertisementsVector->get_1($index);
    }
    public function size_0(): int {
        return $this->advertisementsVector->size_0();
    }
    public function isEnabled_0(): bool {
        return true;
    }
    public function search_1(dynamic $advertisementSearchInterface): dynamic {
        return null;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementCampaigns(): void {
    \org\allbinary\business\advertisement\campaign\AdvertisementCampaigns::jclinit();
}

