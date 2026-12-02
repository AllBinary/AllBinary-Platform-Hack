// Generated Code Do Not Modify
namespace org\allbinary\graphics\color;

class ColorCacheable extends \java\lang\Object_ implements \org\allbinary\logic\util\cache\CacheableInterface {
    public dynamic $key = null;
    public dynamic $color = null;
    public static bool $jci_ColorCacheable = false;

    public static function jclinit(): void {
        if (self::$jci_ColorCacheable) {
            return;
        }
        self::$jci_ColorCacheable = true;
    }

    public function initFields_ColorCacheable(): this {
        return $this;
    }
    public function jinit_ColorCacheable_1(dynamic $key): this {
        $this->jinit_Object_0();
        $this->initFields_ColorCacheable();
        $this->key = $key;
        $this->color = (new \org\allbinary\graphics\color\Color())->jinit_Color_1(\JN::intValue_0(($key)));
        return $this;
    }
    public function getKey_0(): dynamic {
        return $this->key;
    }
    public function getColor_0(): dynamic {
        return $this->color;
    }
    public function setColor_1(dynamic $color): void {
        $this->color = $color;
    }
}

<<__DynamicallyCallable>>
function jclinit_ColorCacheable(): void {
    \org\allbinary\graphics\color\ColorCacheable::jclinit();
}

