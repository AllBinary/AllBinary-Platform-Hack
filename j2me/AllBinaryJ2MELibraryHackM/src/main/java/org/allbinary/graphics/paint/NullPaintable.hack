// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class NullPaintable extends \org\allbinary\graphics\paint\Paintable {
    public static bool $jci_NullPaintable = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NullPaintable) {
            return;
        }
        self::$jci_NullPaintable = true;
        self::$SINGLETON = (new \org\allbinary\graphics\paint\NullPaintable())->jinit_NullPaintable_0();
    }

    public function initFields_NullPaintable(): this {
        return $this;
    }
    public function jinit_NullPaintable_0(): this {
        $this->jinit_Paintable_0();
        $this->initFields_NullPaintable();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullPaintable(): void {
    \org\allbinary\graphics\paint\NullPaintable::jclinit();
}

