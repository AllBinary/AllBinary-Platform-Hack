// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ItemIndexPaintable extends \java\lang\Object_ {
    public static bool $jci_ItemIndexPaintable = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ItemIndexPaintable) {
            return;
        }
        self::$jci_ItemIndexPaintable = true;
        self::$instance = (new \org\allbinary\graphics\form\ItemIndexPaintable())->jinit_ItemIndexPaintable_0();
    }

    public function initFields_ItemIndexPaintable(): this {
        return $this;
    }

    public function jinit_ItemIndexPaintable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ItemIndexPaintable();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function paint_5(dynamic $graphics, int $index, dynamic $item, int $dx, int $dy): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemIndexPaintable(): void {
    \org\allbinary\graphics\form\ItemIndexPaintable::jclinit();
}

