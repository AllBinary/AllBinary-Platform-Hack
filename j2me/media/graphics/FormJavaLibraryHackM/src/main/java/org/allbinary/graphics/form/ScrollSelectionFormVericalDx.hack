// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScrollSelectionFormVericalDx extends \org\allbinary\graphics\form\ItemIndexDx {
    public dynamic $scrollSelectionForm = null;
    public static bool $jci_ScrollSelectionFormVericalDx = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollSelectionFormVericalDx) {
            return;
        }
        self::$jci_ScrollSelectionFormVericalDx = true;
    }

    public function initFields_ScrollSelectionFormVericalDx(): this {
        return $this;
    }
    public function jinit_ScrollSelectionFormVericalDx_1(dynamic $scrollSelectionForm): this {
        $this->jinit_ItemIndexDx_0();
        $this->initFields_ScrollSelectionFormVericalDx();
        $this->scrollSelectionForm = $scrollSelectionForm;
        return $this;
    }
    public function getDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollSelectionForm->getSelectedIndexForPointVerticalDx_4($index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollSelectionFormVericalDx(): void {
    \org\allbinary\graphics\form\ScrollSelectionFormVericalDx::jclinit();
}

