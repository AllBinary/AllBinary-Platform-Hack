// Generated Code Do Not Modify
namespace org\allbinary\graphics\font;

class MyFontProcessor extends \java\lang\Object_ {
    public static bool $jci_MyFontProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MyFontProcessor) {
            return;
        }
        self::$jci_MyFontProcessor = true;
        self::$instance = (new \org\allbinary\graphics\font\MyFontProcessor())->jinit_MyFontProcessor_0();
    }

    public function initFields_MyFontProcessor(): this {
        return $this;
    }

    public function jinit_MyFontProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MyFontProcessor();
        return $this;
    }
    public static function defaultCharWidth_1(dynamic $font): int {
        return $font->charWidth_1(67);
    }
    public static function defaultStringWidth_2(dynamic $font, int $size): int {
        return \JR::arith('MULTIPLY', \org\allbinary\graphics\font\MyFontProcessor::defaultCharWidth_1($font), $size);
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_1(dynamic $graphics): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_MyFontProcessor(): void {
    \org\allbinary\graphics\font\MyFontProcessor::jclinit();
}

