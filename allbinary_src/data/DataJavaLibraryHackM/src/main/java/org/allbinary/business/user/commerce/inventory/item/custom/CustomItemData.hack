// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item\custom;

class CustomItemData extends \java\lang\Object_ {
    public static bool $jci_CustomItemData = false;
    public static dynamic $PACKAGE = 'CUSTOMITEM_PACKAGE';

    public static function jclinit(): void {
        if (self::$jci_CustomItemData) {
            return;
        }
        self::$jci_CustomItemData = true;
    }

    public function initFields_CustomItemData(): this {
        return $this;
    }

    public function jinit_CustomItemData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_CustomItemData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_CustomItemData(): void {
    \org\allbinary\business\user\commerce\inventory\item\custom\CustomItemData::jclinit();
}

