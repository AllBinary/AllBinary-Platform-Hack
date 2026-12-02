// Generated Code Do Not Modify
namespace org\allbinary\game\layer\item;

class LayerInterfaceFactoryImageItem extends \org\allbinary\graphics\form\item\ABCustomImageItem {
    public dynamic $animationArray = null;
    public dynamic $layerInterfaceFactoryInterface = null;
    public static bool $jci_LayerInterfaceFactoryImageItem = false;

    public static function jclinit(): void {
        if (self::$jci_LayerInterfaceFactoryImageItem) {
            return;
        }
        self::$jci_LayerInterfaceFactoryImageItem = true;
    }

    public function initFields_LayerInterfaceFactoryImageItem(): this {
        return $this;
    }
    public function jinit_LayerInterfaceFactoryImageItem_7(dynamic $label, dynamic $img, int $layout, dynamic $altText, dynamic $basicColor, dynamic $animationArray, dynamic $layerInterfaceFactoryInterface): this {
        $this->jinit_ABCustomImageItem_6($label, $img, $layout, $altText, $basicColor, 0);
        $this->initFields_LayerInterfaceFactoryImageItem();
        $this->animationArray = $animationArray;
        $this->layerInterfaceFactoryInterface = $layerInterfaceFactoryInterface;
        return $this;
    }
    public function getLayerInterfaceFactoryInterface_0(): dynamic {
        return $this->layerInterfaceFactoryInterface;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        parent::paintXY_3($graphics, $x, $y);
        $index = \JR::alen($this->animationArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationArray->a[$index]->paintXY_3($graphics, $x, $y);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerInterfaceFactoryImageItem(): void {
    \org\allbinary\game\layer\item\LayerInterfaceFactoryImageItem::jclinit();
}

