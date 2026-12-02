// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item\group;

class BasicGroupItemData extends \java\lang\Object_ {
    public static bool $jci_BasicGroupItemData = false;
    public static dynamic $ITEM_ONE = 'BASICGROUPITEM_ONE';
    public static dynamic $ITEM_TWO = 'BASICGROUPITEM_TWO';
    public static dynamic $ITEM_THREE = 'BASICGROUPITEM_THREE';
    public static dynamic $ITEM_FOUR = 'BASICGROUPITEM_FOUR';
    public static dynamic $ITEM_FIVE = 'BASICGROUPITEM_FIVE';
    public static dynamic $ITEM_SIX = 'BASICGROUPITEM_SIX';
    public static dynamic $ITEM_SEVEN = 'BASICGROUPITEM_SEVEN';
    public static dynamic $ITEM_EIGHT = 'BASICGROUPITEM_EIGHT';
    public static dynamic $ITEM_NINE = 'BASICGROUPITEM_NINE';
    public static dynamic $ITEM_TEN = 'BASICGROUPITEM_TEN';

    public static function jclinit(): void {
        if (self::$jci_BasicGroupItemData) {
            return;
        }
        self::$jci_BasicGroupItemData = true;
    }

    public function initFields_BasicGroupItemData(): this {
        return $this;
    }

    public function jinit_BasicGroupItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGroupItemData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGroupItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\group\BasicGroupItemData::jclinit();
}

