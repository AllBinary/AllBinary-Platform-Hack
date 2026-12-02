// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class StringLocationPaintable extends \org\allbinary\graphics\paint\LocationPaintable {
    public dynamic $value = null;
    public static bool $jci_StringLocationPaintable = false;

    public static function jclinit(): void {
        if (self::$jci_StringLocationPaintable) {
            return;
        }
        self::$jci_StringLocationPaintable = true;
    }

    public function initFields_StringLocationPaintable(): this {
        return $this;
    }
    public function jinit_StringLocationPaintable_1(dynamic $value): this {
        $this->jinit_LocationPaintable_0();
        $this->initFields_StringLocationPaintable();
        $this->value = $value;
        return $this;
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $graphics->drawString_4($this->value, $x, $y, 0);
    }
}

<<__DynamicallyCallable>>
function jclinit_StringLocationPaintable(): void {
    \org\allbinary\graphics\paint\StringLocationPaintable::jclinit();
}

