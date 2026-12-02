// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class PaintableLayerComposite extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $paintableArray = null;
    public static bool $jci_PaintableLayerComposite = false;

    public static function jclinit(): void {
        if (self::$jci_PaintableLayerComposite) {
            return;
        }
        self::$jci_PaintableLayerComposite = true;
    }

    public function initFields_PaintableLayerComposite(): this {
        return $this;
    }
    public function jinit_PaintableLayerComposite_1(dynamic $paintableArray): this {
        $this->jinit_Paintable_0();
        $this->initFields_PaintableLayerComposite();
        $this->paintableArray = $paintableArray;
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $index = \JR::alen($this->paintableArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->paintableArray->a[$index]->paint_1($graphics);
        }
    }
    public function paintThreed_1(dynamic $graphics): void {
        $paintableInterface = \JR::nul();
        $index = \JR::alen($this->paintableArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $paintableInterface = $this->paintableArray->a[$index];
            $paintableInterface->paintThreed_1($graphics);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PaintableLayerComposite(): void {
    \org\allbinary\game\layer\PaintableLayerComposite::jclinit();
}

