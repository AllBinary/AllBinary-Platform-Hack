// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ItemPaintable extends \java\lang\Object_ {
    public static bool $jci_ItemPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_ItemPaintable) {
            return;
        }
        self::$jci_ItemPaintable = true;
    }

    public function initFields_ItemPaintable(): this {
        return $this;
    }

    public function jinit_ItemPaintable_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ItemPaintable();
        return $this;
    }
    public function paint_4(dynamic $graphics, int $currentIndex, int $x, int $y): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemPaintable(): void {
    \org\allbinary\graphics\form\ItemPaintable::jclinit();
}

