// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class ABCustomItem extends \java\lang\Object_ {
    public static bool $jci_ABCustomItem = false;
    public static dynamic $NULL_CUSTOM_ITEM = null;

    public static function jclinit(): void {
        if (self::$jci_ABCustomItem) {
            return;
        }
        self::$jci_ABCustomItem = true;
        self::$NULL_CUSTOM_ITEM = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_ABCustomItem(): this {
        return $this;
    }
    public static function getNullInstance_0(): dynamic {
        if ((\JR::same(self::$NULL_CUSTOM_ITEM, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$NULL_CUSTOM_ITEM = (new \org\allbinary\graphics\form\item\ABCustomItem())->jinit_ABCustomItem_3(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->BLACK, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE);
        }
        return self::$NULL_CUSTOM_ITEM;
    }
    public function jinit_ABCustomItem_3(dynamic $label, dynamic $backgroundBasicColor, dynamic $foregroundBasicColor): this {
        $this->jinit_Object_0();
        $this->initFields_ABCustomItem();
        return $this;
    }
    public function setOwner_1(dynamic $owner): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
    }
    public function paintUnselected_3(dynamic $graphics, int $x, int $y): void {
    }
    public function isFocusable_0(): bool {
        return false;
    }
    public function getLabel_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function setLabel_1(dynamic $label): void {
    }
    public function getHeight_0(): int {
        return 0;
    }
    public function setHeight_1(int $height): void {
    }
    public function getValue_0(): num {
        return \JR::f32(0.0);
    }
    public function setValue_1(num $value): void {
    }
    public function getMinimumWidth_0(): int {
        return 0;
    }
    public function getMinimumHeight_0(): int {
        return 0;
    }
    public function preMeasurement_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_ABCustomItem(): void {
    \org\allbinary\graphics\form\item\ABCustomItem::jclinit();
}

