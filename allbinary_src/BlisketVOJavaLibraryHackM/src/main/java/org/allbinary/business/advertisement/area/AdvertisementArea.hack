// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\area;

class AdvertisementArea extends \java\lang\Object_ implements \org\allbinary\business\advertisement\area\AdvertisementAreaInterface {
    public dynamic $name = null;
    public dynamic $storeName = null;
    public dynamic $description = null;
    public dynamic $advertisementAreaConstraintsInterface = null;
    public dynamic $campaign = null;
    public static bool $jci_AdvertisementArea = false;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementArea) {
            return;
        }
        self::$jci_AdvertisementArea = true;
    }

    public function initFields_AdvertisementArea(): this {
        return $this;
    }
    public function jinit_AdvertisementArea_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementArea();
        $this->name = $hashMap->get_1(\org\allbinary\business\advertisement\area\AdvertisementAreaData::getInstance_0()->NAME);
        $this->storeName = $hashMap->get_1(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME);
        $this->description = $hashMap->get_1(\org\allbinary\business\advertisement\area\AdvertisementAreaData::getInstance_0()->DESCRIPTION);
        $constraintsDomString = $hashMap->get_1(\org\allbinary\business\advertisement\area\AdvertisementAreaData::getInstance_0()->CONSTRAINTS);
        $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($constraintsDomString);
        $this->advertisementAreaConstraintsInterface = (new \org\allbinary\business\advertisement\area\AdvertisementAreaConstraints())->jinit_AdvertisementAreaConstraints_1($document);
        $this->campaign = $hashMap->get_1(\org\allbinary\business\advertisement\campaign\AdvertisementCampaignData::getInstance_0()->NAME);
        return $this;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getStoreName_0(): dynamic {
        return $this->storeName;
    }
    public function getDescription_0(): dynamic {
        return $this->description;
    }
    public function getConstraints_0(): dynamic {
        return $this->advertisementAreaConstraintsInterface;
    }
    public function getCampaign_0(): dynamic {
        return $this->campaign;
    }
    public function setName_1(dynamic $name): void {
        $this->name = $name;
    }
    public function setStoreName_1(dynamic $storeName): void {
        $this->storeName = $storeName;
    }
    public function setDescription_1(dynamic $description): void {
        $this->description = $description;
    }
    public function setConstraints_1(dynamic $advertisementConstraintsInterface): void {
        $this->advertisementAreaConstraintsInterface = $this->advertisementAreaConstraintsInterface;
    }
    public function setCampaign_1(dynamic $campaign): void {
        $this->campaign = $campaign;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementArea(): void {
    \org\allbinary\business\advertisement\area\AdvertisementArea::jclinit();
}

