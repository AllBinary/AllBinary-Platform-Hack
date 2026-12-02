// Generated Code Do Not Modify
namespace org\allbinary\business\advertisement\search;

class AdvertisementSearchData extends \java\lang\Object_ {
    public dynamic $TITLE = null;
    public dynamic $PRICE = null;
    public dynamic $RELEVANCY = null;
    public dynamic $POPULARITY = null;
    public static bool $jci_AdvertisementSearchData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_AdvertisementSearchData) {
            return;
        }
        self::$jci_AdvertisementSearchData = true;
        self::$instance = (new \org\allbinary\business\advertisement\search\AdvertisementSearchData())->jinit_AdvertisementSearchData_0();
    }

    public function initFields_AdvertisementSearchData(): this {
        $this->TITLE = 'AFFILIATE_TITLE';
        $this->PRICE = 'AFFILIATE_PRICE';
        $this->RELEVANCY = 'AFFILIATE_RELEVANCY';
        $this->POPULARITY = 'AFFILIATE_POPULARITY';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_AdvertisementSearchData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AdvertisementSearchData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AdvertisementSearchData(): void {
    \org\allbinary\business\advertisement\search\AdvertisementSearchData::jclinit();
}

