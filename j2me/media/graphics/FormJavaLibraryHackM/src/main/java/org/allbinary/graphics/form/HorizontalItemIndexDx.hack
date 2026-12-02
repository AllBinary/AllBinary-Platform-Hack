// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class HorizontalItemIndexDx extends \org\allbinary\graphics\form\ItemIndexDx {
    public dynamic $scrollCurrentSelectionForm = null;
    public static bool $jci_HorizontalItemIndexDx = false;

    public static function jclinit(): void {
        if (self::$jci_HorizontalItemIndexDx) {
            return;
        }
        self::$jci_HorizontalItemIndexDx = true;
    }

    public function initFields_HorizontalItemIndexDx(): this {
        return $this;
    }
    public function jinit_HorizontalItemIndexDx_1(dynamic $scrollCurrentSelectionForm): this {
        $this->jinit_ItemIndexDx_0();
        $this->initFields_HorizontalItemIndexDx();
        $this->scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        return $this;
    }
    public function getDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollCurrentSelectionForm->getXHorizontalForm_4($index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_HorizontalItemIndexDx(): void {
    \org\allbinary\graphics\form\HorizontalItemIndexDx::jclinit();
}

