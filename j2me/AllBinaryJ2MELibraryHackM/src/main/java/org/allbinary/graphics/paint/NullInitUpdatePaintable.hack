// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class NullInitUpdatePaintable extends \org\allbinary\graphics\paint\InitUpdatePaintable {
    public static bool $jci_NullInitUpdatePaintable = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NullInitUpdatePaintable) {
            return;
        }
        self::$jci_NullInitUpdatePaintable = true;
        self::$SINGLETON = (new \org\allbinary\graphics\paint\NullInitUpdatePaintable())->jinit_NullInitUpdatePaintable_0();
    }

    public function initFields_NullInitUpdatePaintable(): this {
        return $this;
    }
    public function jinit_NullInitUpdatePaintable_0(): this {
        $this->jinit_InitUpdatePaintable_0();
        $this->initFields_NullInitUpdatePaintable();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullInitUpdatePaintable(): void {
    \org\allbinary\graphics\paint\NullInitUpdatePaintable::jclinit();
}

