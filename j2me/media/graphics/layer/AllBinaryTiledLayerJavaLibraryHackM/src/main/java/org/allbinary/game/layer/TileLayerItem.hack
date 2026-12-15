// Generated Code Do Not Modify
namespace org\allbinary\game\layer;

class TileLayerItem extends \org\allbinary\graphics\form\item\ABCustomItem implements \org\allbinary\graphics\form\item\ABCustomItemInterface {
    public dynamic $tiledLayer = null;
    public static bool $jci_TileLayerItem = false;

    public static function jclinit(): void {
        if (self::$jci_TileLayerItem) {
            return;
        }
        self::$jci_TileLayerItem = true;
    }

    public function initFields_TileLayerItem(): this {
        return $this;
    }
    public function jinit_TileLayerItem_6(dynamic $label, dynamic $tiledLayer, int $layout, dynamic $altText, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_TileLayerItem();
        $this->tiledLayer = $tiledLayer;
        return $this;
    }
    public function setOwner_1_Screen(dynamic $owner): void {
    }
    public function getMinimumWidth_0(): int {
        return $this->tiledLayer->getWidth_0();
    }
    public function getMinimumHeight_0(): int {
        return $this->tiledLayer->getHeight_0();
    }
    public function getMinContentHeight_0(): int {
        return $this->tiledLayer->getHeight_0();
    }
    public function getMinContentWidth_0(): int {
        return $this->tiledLayer->getWidth_0();
    }
    public function getPrefContentHeight_1(int $width): int {
        return $this->tiledLayer->getHeight_0();
    }
    public function getPrefContentWidth_1(int $height): int {
        return $this->tiledLayer->getWidth_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->tiledLayer->setPosition_3($x, $y, $this->tiledLayer->getZP_0());
        $this->tiledLayer->paint_1($graphics);
    }
    public function paintUnselected_3(dynamic $graphics, int $x, int $y): void {
    }
    public function getLabel_0(): dynamic {
        return parent::getLabel_0();
    }
    public function setOwner_1_Displayable(dynamic $a1): void {
        (new \ReflectionMethod(parent::class, 'setOwner_1_Displayable'))->invoke($this, $a1);
    }
    public function setOwner_1(dynamic $a1): void {
        if ((\JR::isA($a1, 'Screen') || $a1 === null)) {
            $this->setOwner_1_Screen($a1); return;
        }
        if ((\JR::isA($a1, 'Displayable') || $a1 === null)) {
            $this->setOwner_1_Displayable($a1); return;
        }
        $this->setOwner_1_Screen($a1); return;
    }
}

<<__DynamicallyCallable>>
function jclinit_TileLayerItem(): void {
    \org\allbinary\game\layer\TileLayerItem::jclinit();
}

