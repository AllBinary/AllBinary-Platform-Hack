// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item;

class BasicItemData extends \java\lang\Object_ {
    public dynamic $ITEM = null;
    public dynamic $TOTAL = null;
    public dynamic $ID = null;
    public dynamic $NUMBER = null;
    public dynamic $INBASKETS = null;
    public dynamic $WEIGHT = null;
    public dynamic $NEWORUSED = null;
    public dynamic $SUMMARY = null;
    public dynamic $DISTRIBUTOR = null;
    public dynamic $IDUSEDBYDISTRIBUTOR = null;
    public dynamic $PRODUCEDBY = null;
    public dynamic $PRODUCTIONDATE = null;
    public dynamic $STARTPRODUCTIONDATE = null;
    public dynamic $DESCRIPTION = null;
    public dynamic $KEYWORDS = null;
    public dynamic $CATEGORY = null;
    public dynamic $TYPE = null;
    public dynamic $IMAGE = null;
    public dynamic $SMALLIMAGE = null;
    public dynamic $MEDIUMIMAGE = null;
    public dynamic $LARGEIMAGE = null;
    public dynamic $PRICE = null;
    public dynamic $COMMENT = null;
    public dynamic $CUSTOMS = null;
    public dynamic $DOWNLOADS = null;
    public dynamic $GROUPS = null;
    public dynamic $OPTIONS = null;
    public dynamic $PERMISSIONS = null;
    public dynamic $SPECIALS = null;
    public static bool $jci_BasicItemData = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BasicItemData) {
            return;
        }
        self::$jci_BasicItemData = true;
        self::$instance = (new \org\allbinary\business\user\commerce\inventory\item\BasicItemData())->jinit_BasicItemData_0();
    }

    public function initFields_BasicItemData(): this {
        $this->ITEM = 'BASICITEM';
        $this->TOTAL = 'BASICITEM_TOTAL';
        $this->ID = 'BASICITEM_ID';
        $this->NUMBER = 'BASICITEM_NUMBER';
        $this->INBASKETS = 'BASICITEM_IN_BASKETS';
        $this->WEIGHT = 'BASICITEM_WEIGHT';
        $this->NEWORUSED = 'BASICITEM_NEW_OR_USED';
        $this->SUMMARY = 'BASICITEM_SUMMARY';
        $this->DISTRIBUTOR = 'BASICITEM_DISTRIBUTOR';
        $this->IDUSEDBYDISTRIBUTOR = 'BASICITEM_IDUSEDBYDISTRIBUTOR';
        $this->PRODUCEDBY = 'BASICITEM_PRODUCEDBY';
        $this->PRODUCTIONDATE = 'BASICITEM_PRODUCTIONDATE';
        $this->STARTPRODUCTIONDATE = 'BASICITEM_STARTPRODUCTIONDATE';
        $this->DESCRIPTION = 'BASICITEM_DESCRIPTION';
        $this->KEYWORDS = 'BASICITEM_KEYWORDS';
        $this->CATEGORY = 'BASICITEM_CATEGORY';
        $this->TYPE = 'BASICITEM_TYPE';
        $this->IMAGE = 'BASICITEM_IMG';
        $this->SMALLIMAGE = 'BASICITEM_SMALL_IMG';
        $this->MEDIUMIMAGE = 'BASICITEM_MEDIUM_IMG';
        $this->LARGEIMAGE = 'BASICITEM_LARGE_IMG';
        $this->PRICE = 'BASICITEM_PRICE';
        $this->COMMENT = 'BASICITEM_COMMENT';
        $this->CUSTOMS = 'BASICITEM_CUSTOMS';
        $this->DOWNLOADS = 'BASICITEM_DOWNLOADS';
        $this->GROUPS = 'BASICITEM_GROUPS';
        $this->OPTIONS = 'BASICITEM_OPTIONS';
        $this->PERMISSIONS = 'BASICITEM_PERMISSIONS';
        $this->SPECIALS = 'BASICITEM_SPECIALS';
        return $this;
    }

    public function jinit_BasicItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicItemData();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\BasicItemData::jclinit();
}

