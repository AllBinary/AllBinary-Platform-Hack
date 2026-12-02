// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\canvas;

class IntegerDimension extends \java\lang\Object_ {
    public int $width = 0;
    public int $height = 0;
    public static bool $jci_IntegerDimension = false;

    public static function jclinit(): void {
        if (self::$jci_IntegerDimension) {
            return;
        }
        self::$jci_IntegerDimension = true;
    }

    public function initFields_IntegerDimension(): this {
        return $this;
    }
    public function jinit_IntegerDimension_2(int $width, int $height): this {
        $this->jinit_Object_0();
        $this->initFields_IntegerDimension();
        $this->setWidth_1($width);
        $this->setHeight_1($height);
        return $this;
    }
    public function getWidth_0(): int {
        return $this->width;
    }
    public function setWidth_1(int $width): void {
        $this->width = $width;
    }
    public function getHeight_0(): int {
        return $this->height;
    }
    public function setHeight_1(int $height): void {
        $this->height = $height;
    }
}

<<__DynamicallyCallable>>
function jclinit_IntegerDimension(): void {
    \org\allbinary\graphics\j2me\workarea\canvas\IntegerDimension::jclinit();
}

