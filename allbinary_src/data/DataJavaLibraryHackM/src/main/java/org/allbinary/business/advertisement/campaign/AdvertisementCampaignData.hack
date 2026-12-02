// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\campaign;

class AdvertisementCampaignData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $DESCRIPTION = null;
    public dynamic $CONFIG = null;
    public static bool $jci_AdvertisementCampaignData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementCampaignData) {
            return;
        }
        self::$jci_AdvertisementCampaignData = true;
        self::$instance = (new \org\allbinary\business\advertisement\campaign\AdvertisementCampaignData())->jinit_AdvertisementCampaignData_0();
    }

    public function initFields_AdvertisementCampaignData(): this {
        $this->NAME = 'ADVERTISEMENTCAMPAIGN_NAME';
        $this->DESCRIPTION = 'ADVERTISEMENTCAMPAIGN_DESCRIPTION';
        $this->CONFIG = 'ADVERTISEMENTCAMPAIGN_CONFIG';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AdvertisementCampaignData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementCampaignData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementCampaignData(): void {
    \org\allbinary\business\advertisement\campaign\AdvertisementCampaignData::jclinit();
}

