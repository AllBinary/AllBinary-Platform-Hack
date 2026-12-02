// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item;

class ItemData extends \java\lang\Object_ {
    public static bool $jci_ItemData = false;
    public static dynamic $ITEM = 'ITEM';

    public static function jclinit(): void {
        if (self::$jci_ItemData) {
            return;
        }
        self::$jci_ItemData = true;
    }

    public function initFields_ItemData(): this {
        return $this;
    }

    public function jinit_ItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ItemData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\ItemData::jclinit();
}

