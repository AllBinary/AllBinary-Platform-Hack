// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement;

class AdvertisementData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $DESCRIPTION = null;
    public static bool $jci_AdvertisementData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementData) {
            return;
        }
        self::$jci_AdvertisementData = true;
        self::$instance = (new \org\allbinary\business\advertisement\AdvertisementData())->jinit_AdvertisementData_0();
    }

    public function initFields_AdvertisementData(): this {
        $this->NAME = 'ADVERTISEMENT_NAME';
        $this->DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AdvertisementData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementData(): void {
    \org\allbinary\business\advertisement\AdvertisementData::jclinit();
}

