// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class ItemColorFactory extends \java\lang\Object_ {
    public int $INVERT_PAINT = 0;
    public int $PAINT = 0;
    public int $TEXT_FIELD_NO_FOCUS = 0;
    public static bool $jci_ItemColorFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ItemColorFactory) {
            return;
        }
        self::$jci_ItemColorFactory = true;
        self::$instance = (new \org\allbinary\graphics\ItemColorFactory())->jinit_ItemColorFactory_0();
    }

    public function initFields_ItemColorFactory(): this {
        $this->INVERT_PAINT = \JR::i32(0xFF000000);
        $this->PAINT = \JR::i32(0xFFe07718);
        $this->TEXT_FIELD_NO_FOCUS = 0x7F7F7F;
        return $this;
    }

    public function jinit_ItemColorFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ItemColorFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ItemColorFactory(): void {
    \org\allbinary\graphics\ItemColorFactory::jclinit();
}

