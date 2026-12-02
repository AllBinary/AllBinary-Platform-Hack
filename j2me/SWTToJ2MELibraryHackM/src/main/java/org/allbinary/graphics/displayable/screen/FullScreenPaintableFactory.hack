// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class FullScreenPaintableFactory extends \java\lang\Object_ {
    public dynamic $paintable = null;
    public static bool $jci_FullScreenPaintableFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FullScreenPaintableFactory) {
            return;
        }
        self::$jci_FullScreenPaintableFactory = true;
        self::$instance = (new \org\allbinary\graphics\displayable\screen\FullScreenPaintableFactory())->jinit_FullScreenPaintableFactory_0();
    }

    public function initFields_FullScreenPaintableFactory(): this {
        $this->paintable = \org\allbinary\game\paint\FullScreenPaintable::getInstance_0();
        return $this;
    }

    public function jinit_FullScreenPaintableFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FullScreenPaintableFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_FullScreenPaintableFactory(): void {
    \org\allbinary\graphics\displayable\screen\FullScreenPaintableFactory::jclinit();
}

