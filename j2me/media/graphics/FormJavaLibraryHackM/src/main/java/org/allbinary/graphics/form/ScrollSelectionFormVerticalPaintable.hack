// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScrollSelectionFormVerticalPaintable extends \org\allbinary\graphics\form\ItemIndexPaintable {
    public dynamic $scrollSelectionForm = null;
    public static bool $jci_ScrollSelectionFormVerticalPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollSelectionFormVerticalPaintable) {
            return;
        }
        self::$jci_ScrollSelectionFormVerticalPaintable = true;
    }

    public function initFields_ScrollSelectionFormVerticalPaintable(): this {
        return $this;
    }
    public function jinit_ScrollSelectionFormVerticalPaintable_1(dynamic $scrollSelectionForm): this {
        $this->jinit_ItemIndexPaintable_0();
        $this->initFields_ScrollSelectionFormVerticalPaintable();
        $this->scrollSelectionForm = $scrollSelectionForm;
        return $this;
    }
    public function paint_5(dynamic $graphics, int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollSelectionForm->paintItemVertical_5($graphics, $index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollSelectionFormVerticalPaintable(): void {
    \org\allbinary\graphics\form\ScrollSelectionFormVerticalPaintable::jclinit();
}

