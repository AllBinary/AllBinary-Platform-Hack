// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class MultipleScrollSelectionFormVerticalPaintable extends \org\allbinary\graphics\form\ItemIndexPaintable {
    public dynamic $multipleScrollSelectionForm = null;
    public static bool $jci_MultipleScrollSelectionFormVerticalPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_MultipleScrollSelectionFormVerticalPaintable) {
            return;
        }
        self::$jci_MultipleScrollSelectionFormVerticalPaintable = true;
    }

    public function initFields_MultipleScrollSelectionFormVerticalPaintable(): this {
        return $this;
    }
    public function jinit_MultipleScrollSelectionFormVerticalPaintable_1(dynamic $multipleScrollSelectionForm): this {
        $this->jinit_ItemIndexPaintable_0();
        $this->initFields_MultipleScrollSelectionFormVerticalPaintable();
        $this->multipleScrollSelectionForm = $multipleScrollSelectionForm;
        return $this;
    }
    public function paint_5(dynamic $graphics, int $index, dynamic $item, int $dx, int $dy): int {
        return $this->multipleScrollSelectionForm->paintVertical_5($graphics, $index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_MultipleScrollSelectionFormVerticalPaintable(): void {
    \org\allbinary\graphics\form\MultipleScrollSelectionFormVerticalPaintable::jclinit();
}

