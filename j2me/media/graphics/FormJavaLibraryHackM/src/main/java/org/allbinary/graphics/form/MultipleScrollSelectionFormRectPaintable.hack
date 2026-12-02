// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class MultipleScrollSelectionFormRectPaintable extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $multipleScrollSelectionForm = null;
    public static bool $jci_MultipleScrollSelectionFormRectPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_MultipleScrollSelectionFormRectPaintable) {
            return;
        }
        self::$jci_MultipleScrollSelectionFormRectPaintable = true;
    }

    public function initFields_MultipleScrollSelectionFormRectPaintable(): this {
        return $this;
    }
    public function jinit_MultipleScrollSelectionFormRectPaintable_1(dynamic $multipleScrollSelectionForm): this {
        $this->jinit_Paintable_0();
        $this->initFields_MultipleScrollSelectionFormRectPaintable();
        $this->multipleScrollSelectionForm = $multipleScrollSelectionForm;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->multipleScrollSelectionForm->fillRect_1($graphics);
    }
}

<<__DynamicallyCallable>>
function jclinit_MultipleScrollSelectionFormRectPaintable(): void {
    \org\allbinary\graphics\form\MultipleScrollSelectionFormRectPaintable::jclinit();
}

