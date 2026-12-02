// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class ABCustomImageItem extends \org\allbinary\graphics\form\item\ABCustomItem {
    public int $yOffset = 0;
    public static bool $jci_ABCustomImageItem = false;

    public static function jclinit(): void {
        if (self::$jci_ABCustomImageItem) {
            return;
        }
        self::$jci_ABCustomImageItem = true;
    }

    public function initFields_ABCustomImageItem(): this {
        $this->yOffset = 0;
        return $this;
    }
    public function jinit_ABCustomImageItem_6(dynamic $label, dynamic $image, int $layout, dynamic $altText, dynamic $basicColor, int $yOffset): this {
        $this->jinit_ABCustomItem_3($label, $basicColor, $basicColor);
        $this->initFields_ABCustomImageItem();
        return $this;
    }
    public function getImage_0(): dynamic {
        return \javax\microedition\lcdui\NullImage::$NULL_IMAGE;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABCustomImageItem(): void {
    \org\allbinary\graphics\form\item\ABCustomImageItem::jclinit();
}

