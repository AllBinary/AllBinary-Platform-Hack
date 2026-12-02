// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class TempHorizontalItemIndexDx extends \org\allbinary\graphics\form\ItemIndexDx {
    public dynamic $scrollCurrentSelectionForm = null;
    public static bool $jci_TempHorizontalItemIndexDx = false;

    public static function jclinit(): void {
        if (self::$jci_TempHorizontalItemIndexDx) {
            return;
        }
        self::$jci_TempHorizontalItemIndexDx = true;
    }

    public function initFields_TempHorizontalItemIndexDx(): this {
        return $this;
    }
    public function jinit_TempHorizontalItemIndexDx_1(dynamic $scrollCurrentSelectionForm): this {
        $this->jinit_ItemIndexDx_0();
        $this->initFields_TempHorizontalItemIndexDx();
        $this->scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        return $this;
    }
    public function getDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollCurrentSelectionForm->getXTempHorizontalForm_4($index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_TempHorizontalItemIndexDx(): void {
    \org\allbinary\graphics\form\TempHorizontalItemIndexDx::jclinit();
}

