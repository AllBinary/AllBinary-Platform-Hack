// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\area;

class AdvertisementAreaData extends \java\lang\Object_ {
    public dynamic $NAME = null;
    public dynamic $DESCRIPTION = null;
    public dynamic $CONSTRAINTS = null;
    public static bool $jci_AdvertisementAreaData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementAreaData) {
            return;
        }
        self::$jci_AdvertisementAreaData = true;
        self::$instance = (new \org\allbinary\business\advertisement\area\AdvertisementAreaData())->jinit_AdvertisementAreaData_0();
    }

    public function initFields_AdvertisementAreaData(): this {
        $this->NAME = 'ADVERTISEMENT_NAME';
        $this->DESCRIPTION = 'ADVERTISEMENT_DESCRIPTION';
        $this->CONSTRAINTS = 'ADVERTISEMENT_CONSTRAINTS';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AdvertisementAreaData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementAreaData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementAreaData(): void {
    \org\allbinary\business\advertisement\area\AdvertisementAreaData::jclinit();
}

