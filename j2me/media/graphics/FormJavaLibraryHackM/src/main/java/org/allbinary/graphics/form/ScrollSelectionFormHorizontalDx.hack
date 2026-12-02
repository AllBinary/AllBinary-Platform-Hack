// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScrollSelectionFormHorizontalDx extends \org\allbinary\graphics\form\ItemIndexDx {
    public dynamic $scrollSelectionForm = null;
    public static bool $jci_ScrollSelectionFormHorizontalDx = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollSelectionFormHorizontalDx) {
            return;
        }
        self::$jci_ScrollSelectionFormHorizontalDx = true;
    }

    public function initFields_ScrollSelectionFormHorizontalDx(): this {
        return $this;
    }
    public function jinit_ScrollSelectionFormHorizontalDx_1(dynamic $scrollSelectionForm): this {
        $this->jinit_ItemIndexDx_0();
        $this->initFields_ScrollSelectionFormHorizontalDx();
        $this->scrollSelectionForm = $scrollSelectionForm;
        return $this;
    }
    public function getDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollSelectionForm->getSelectedIndexForPointHorizontalDx_4($index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollSelectionFormHorizontalDx(): void {
    \org\allbinary\graphics\form\ScrollSelectionFormHorizontalDx::jclinit();
}

