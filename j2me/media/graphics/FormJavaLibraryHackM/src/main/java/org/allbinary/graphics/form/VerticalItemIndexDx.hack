// Generated Code Do Not Modify
namespace org\allbinary\graphics\form;

class VerticalItemIndexDx extends \org\allbinary\graphics\form\ItemIndexDx {
    public dynamic $scrollCurrentSelectionForm = null;
    public static bool $jci_VerticalItemIndexDx = false;

    public static function jclinit(): void {
        if (self::$jci_VerticalItemIndexDx) {
            return;
        }
        self::$jci_VerticalItemIndexDx = true;
    }

    public function initFields_VerticalItemIndexDx(): this {
        return $this;
    }
    public function jinit_VerticalItemIndexDx_1(dynamic $scrollCurrentSelectionForm): this {
        $this->jinit_ItemIndexDx_0();
        $this->initFields_VerticalItemIndexDx();
        $this->scrollCurrentSelectionForm = $scrollCurrentSelectionForm;
        return $this;
    }
    public function getDx_4(int $index, dynamic $item, int $dx, int $dy): int {
        return $this->scrollCurrentSelectionForm->getXVerticalForm_4($index, $item, $dx, $dy);
    }
}

<<__DynamicallyCallable>>
function jclinit_VerticalItemIndexDx(): void {
    \org\allbinary\graphics\form\VerticalItemIndexDx::jclinit();
}

