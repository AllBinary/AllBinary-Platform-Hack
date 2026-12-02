// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class ABCustomGaugeItem extends \org\allbinary\graphics\form\item\ABCustomItem {
    public static bool $jci_ABCustomGaugeItem = false;
    public static dynamic $NULL_GAUGE_ITEM = null;

    public static function jclinit(): void {
        if (self::$jci_ABCustomGaugeItem) {
            return;
        }
        self::$jci_ABCustomGaugeItem = true;
        self::$NULL_GAUGE_ITEM = (new \org\allbinary\graphics\form\item\ABCustomGaugeItem())->jinit_ABCustomGaugeItem_5(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, 1, 0, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE);
    }

    public function initFields_ABCustomGaugeItem(): this {
        return $this;
    }
    public function jinit_ABCustomGaugeItem_5(dynamic $label, int $maxValue, int $initialValue, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_ABCustomItem_3($label, $backgroundBasicColor, $foregroundBasicColor);
        $this->initFields_ABCustomGaugeItem();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABCustomGaugeItem(): void {
    \org\allbinary\graphics\form\item\ABCustomGaugeItem::jclinit();
}

