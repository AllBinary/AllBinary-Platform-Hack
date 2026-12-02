// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class ScrollSelectionFormTempHorizontalDx extends \org\allbinary\graphics\form\ItemIndexDx {
    public dynamic $scrollSelectionForm = null;
    public static bool $jci_ScrollSelectionFormTempHorizontalDx = false;

    public static function jclinit(): void {
        if (self::$jci_ScrollSelectionFormTempHorizontalDx) {
            return;
        }
        self::$jci_ScrollSelectionFormTempHorizontalDx = true;
    }

    public function initFields_ScrollSelectionFormTempHorizontalDx(): this {
        return $this;
    }
    public function jinit_ScrollSelectionFormTempHorizontalDx_1(dynamic $scrollSelectionForm): this {
        $this->jinit_ItemIndexDx_0();
        $this->initFields_ScrollSelectionFormTempHorizontalDx();
        $this->scrollSelectionForm = $scrollSelectionForm;
        return $this;
    }
    public function getDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollSelectionForm->getSelectedIndexForPointTempHorizontalDx_4($index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_ScrollSelectionFormTempHorizontalDx(): void {
    \org\allbinary\graphics\form\ScrollSelectionFormTempHorizontalDx::jclinit();
}

