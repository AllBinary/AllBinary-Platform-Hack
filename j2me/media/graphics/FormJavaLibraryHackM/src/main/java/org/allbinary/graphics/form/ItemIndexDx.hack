// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ItemIndexDx extends \java\lang\Object_ {
    public static bool $jci_ItemIndexDx = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ItemIndexDx) {
            return;
        }
        self::$jci_ItemIndexDx = true;
        self::$instance = (new \org\allbinary\graphics\form\ItemIndexDx())->jinit_ItemIndexDx_0();
    }

    public function initFields_ItemIndexDx(): this {
        return $this;
    }

    public function jinit_ItemIndexDx_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ItemIndexDx();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemIndexDx(): void {
    \org\allbinary\graphics\form\ItemIndexDx::jclinit();
}

