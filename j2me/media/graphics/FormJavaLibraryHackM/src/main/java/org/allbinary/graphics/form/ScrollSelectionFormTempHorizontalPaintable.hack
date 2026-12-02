// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScrollSelectionFormTempHorizontalPaintable extends \org\allbinary\graphics\form\ItemIndexPaintable {
    public dynamic $scrollSelectionForm = null;
    public static bool $jci_ScrollSelectionFormTempHorizontalPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollSelectionFormTempHorizontalPaintable) {
            return;
        }
        self::$jci_ScrollSelectionFormTempHorizontalPaintable = true;
    }

    public function initFields_ScrollSelectionFormTempHorizontalPaintable(): this {
        return $this;
    }
    public function jinit_ScrollSelectionFormTempHorizontalPaintable_1(dynamic $scrollSelectionForm): this {
        $this->jinit_ItemIndexPaintable_0();
        $this->initFields_ScrollSelectionFormTempHorizontalPaintable();
        $this->scrollSelectionForm = $scrollSelectionForm;
        return $this;
    }
    public function paint_5(dynamic $graphics, int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollSelectionForm->paintItemTempHorizontal_5($graphics, $index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollSelectionFormTempHorizontalPaintable(): void {
    \org\allbinary\graphics\form\ScrollSelectionFormTempHorizontalPaintable::jclinit();
}

