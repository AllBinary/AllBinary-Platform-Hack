// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class ABTextItem extends \org\allbinary\graphics\form\item\CustomCustomItem implements \org\allbinary\graphics\form\item\ABCustomItemInterface {
    public static bool $jci_ABTextItem = false;

    public static function jclinit(): void {
        if (self::$jci_ABTextItem) {
            return;
        }
        self::$jci_ABTextItem = true;
    }

    public function initFields_ABTextItem(): this {
        return $this;
    }
    public function jinit_ABTextItem_5(dynamic $label, int $layout, dynamic $altText, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_CustomCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_ABTextItem();
        return $this;
    }
    public function keyPressed_1(int $keyCode): void {
    }
    public function paintUnselected_3(dynamic $graphics, int $x, int $y): void {
    }
    public function getLabelStringComponent_0(): dynamic {
        return \org\allbinary\graphics\form\item\ABStringComponent::$NULL_STRING_COMPONENT;
    }
    public function getMinimumWidth_0(): int {
        return parent::getMinimumWidth_0();
    }
    public function getMinimumHeight_0(): int {
        return parent::getMinimumHeight_0();
    }
    public function getLabel_0(): dynamic {
        return parent::getLabel_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        parent::paintXY_3($graphics, $x, $y);
    }
}

<<__DynamicallyCallable>>
function jclinit_ABTextItem(): void {
    \org\allbinary\graphics\form\item\ABTextItem::jclinit();
}

