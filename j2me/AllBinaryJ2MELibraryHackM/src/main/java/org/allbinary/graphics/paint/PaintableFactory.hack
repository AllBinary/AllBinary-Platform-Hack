// Generated Code Do Not Modify
namespace org\allbinary\graphics\paint;

class PaintableFactory extends \java\lang\Object_ {
    public static bool $jci_PaintableFactory = false;

    public static function jclinit(): void {
        if (self::$jci_PaintableFactory) {
            return;
        }
        self::$jci_PaintableFactory = true;
    }

    public function initFields_PaintableFactory(): this {
        return $this;
    }

    public function jinit_PaintableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_PaintableFactory();
        return $this;
    }
    public function getInstance_0(): dynamic {
        return \org\allbinary\graphics\paint\NullPaintable::getInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PaintableFactory(): void {
    \org\allbinary\graphics\paint\PaintableFactory::jclinit();
}

