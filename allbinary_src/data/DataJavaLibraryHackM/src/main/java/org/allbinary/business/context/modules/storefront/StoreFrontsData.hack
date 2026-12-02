// Generated Code Do Not Modify
namespace org\allbinary\business\context\modules\storefront;

class StoreFrontsData extends \java\lang\Object_ {
    public dynamic $TYPE = null;
    public dynamic $RETAIL = null;
    public dynamic $SUBSCRIPTION = null;
    public dynamic $AUCTION = null;
    public dynamic $NEWS = null;
    public dynamic $BLOG = null;
    public dynamic $FORUM = null;
    public static bool $jci_StoreFrontsData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_StoreFrontsData) {
            return;
        }
        self::$jci_StoreFrontsData = true;
        self::$instance = (new \org\allbinary\business\context\modules\storefront\StoreFrontsData())->jinit_StoreFrontsData_0();
    }

    public function initFields_StoreFrontsData(): this {
        $this->TYPE = 'STOREFRONTS_TYPE';
        $this->RETAIL = 'STOREFRONTS_RETAIL';
        $this->SUBSCRIPTION = 'STOREFRONTS_SUBSCRIPTION';
        $this->AUCTION = 'STOREFRONTS_AUCTION';
        $this->NEWS = 'STOREFRONTS_NEWS';
        $this->BLOG = 'STOREFRONTS_BLOG';
        $this->FORUM = 'STOREFRONTS_FORUM';
        return $this;
    }

    public function jinit_StoreFrontsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_StoreFrontsData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreFrontsData(): void {
    \org\allbinary\business\context\modules\storefront\StoreFrontsData::jclinit();
}

