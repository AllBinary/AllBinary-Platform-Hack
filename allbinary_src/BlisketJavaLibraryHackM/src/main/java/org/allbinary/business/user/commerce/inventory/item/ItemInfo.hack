// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item;

class ItemInfo extends \java\lang\Object_ {
    public dynamic $type = null;
    public dynamic $view = null;
    public dynamic $data = null;
    public dynamic $creationDate = null;
    public dynamic $lastModified = null;
    public static bool $jci_ItemInfo = false;

    public static function jclinit(): void {
        if (self::$jci_ItemInfo) {
            return;
        }
        self::$jci_ItemInfo = true;
    }

    public function initFields_ItemInfo(): this {
        return $this;
    }
    public function jinit_ItemInfo_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ItemInfo();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemInfo(): void {
    \org\allbinary\business\user\commerce\inventory\item\ItemInfo::jclinit();
}

