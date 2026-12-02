// Generated Code Do Not Modify
namespace org\allbinary\graphics\font;

class FontDebugFactory extends \java\lang\Object_ {
    public static bool $jci_FontDebugFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FontDebugFactory) {
            return;
        }
        self::$jci_FontDebugFactory = true;
        self::$instance = (new \org\allbinary\graphics\font\FontDebugFactory())->jinit_FontDebugFactory_0();
    }

    public function initFields_FontDebugFactory(): this {
        return $this;
    }

    public function jinit_FontDebugFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FontDebugFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function setFont_2(dynamic $font, dynamic $graphics): void {
        $graphics->setFont_1($font);
    }
}

<<__DynamicallyCallable>>
function jclinit_FontDebugFactory(): void {
    \org\allbinary\graphics\font\FontDebugFactory::jclinit();
}

