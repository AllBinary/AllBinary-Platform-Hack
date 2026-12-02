// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class MultipleScrollSelectionFormHorizontalPaintable extends \org\allbinary\graphics\form\ItemIndexPaintable {
    public dynamic $multipleScrollSelectionForm = null;
    public static bool $jci_MultipleScrollSelectionFormHorizontalPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_MultipleScrollSelectionFormHorizontalPaintable) {
            return;
        }
        self::$jci_MultipleScrollSelectionFormHorizontalPaintable = true;
    }

    public function initFields_MultipleScrollSelectionFormHorizontalPaintable(): this {
        return $this;
    }
    public function jinit_MultipleScrollSelectionFormHorizontalPaintable_1(dynamic $multipleScrollSelectionForm): this {
        $this->jinit_ItemIndexPaintable_0();
        $this->initFields_MultipleScrollSelectionFormHorizontalPaintable();
        $this->multipleScrollSelectionForm = $multipleScrollSelectionForm;
        return $this;
    }
    public function paint_5(dynamic $graphics, int $index, dynamic $item, int $dx, int $dy): int {
        return $this->multipleScrollSelectionForm->paintHorizontal_5($graphics, $index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_MultipleScrollSelectionFormHorizontalPaintable(): void {
    \org\allbinary\graphics\form\MultipleScrollSelectionFormHorizontalPaintable::jclinit();
}

