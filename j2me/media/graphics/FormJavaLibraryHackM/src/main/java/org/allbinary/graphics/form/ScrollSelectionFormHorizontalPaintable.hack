// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScrollSelectionFormHorizontalPaintable extends \org\allbinary\graphics\form\ItemIndexPaintable {
    public dynamic $scrollSelectionForm = null;
    public static bool $jci_ScrollSelectionFormHorizontalPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollSelectionFormHorizontalPaintable) {
            return;
        }
        self::$jci_ScrollSelectionFormHorizontalPaintable = true;
    }

    public function initFields_ScrollSelectionFormHorizontalPaintable(): this {
        return $this;
    }
    public function jinit_ScrollSelectionFormHorizontalPaintable_1(dynamic $scrollSelectionForm): this {
        $this->jinit_ItemIndexPaintable_0();
        $this->initFields_ScrollSelectionFormHorizontalPaintable();
        $this->scrollSelectionForm = $scrollSelectionForm;
        return $this;
    }
    public function paint_5(dynamic $graphics, int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollSelectionForm->paintItemHorizontal_5($graphics, $index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollSelectionFormHorizontalPaintable(): void {
    \org\allbinary\graphics\form\ScrollSelectionFormHorizontalPaintable::jclinit();
}

