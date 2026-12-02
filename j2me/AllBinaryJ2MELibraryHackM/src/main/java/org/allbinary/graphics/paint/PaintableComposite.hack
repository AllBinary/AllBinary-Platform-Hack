// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class PaintableComposite extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $paintableArray = null;
    public static bool $jci_PaintableComposite = false;

    public static function jclinit(): void {
        if (self::$jci_PaintableComposite) {
            return;
        }
        self::$jci_PaintableComposite = true;
    }

    public function initFields_PaintableComposite(): this {
        return $this;
    }
    public function jinit_PaintableComposite_1(dynamic $paintableArray): this {
        $this->jinit_Paintable_0();
        $this->initFields_PaintableComposite();
        $this->paintableArray = $paintableArray;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $index = \JR::i32(\JR::alen($this->paintableArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->paintableArray->a[$index]->paint_1($graphics);
        }
    }
    public function paintThreed_1(dynamic $graphics): void {
        $index = \JR::i32(\JR::alen($this->paintableArray) - 1);
        for (; ($index >= 0); $index = \JR::i32($index - 1)) {
            $this->paintableArray->a[$index]->paintThreed_1($graphics);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaintableComposite(): void {
    \org\allbinary\graphics\paint\PaintableComposite::jclinit();
}

