// Generated Code Do Not Modify
namespace org\allbinary\graphics;

class Rectangle extends \java\lang\Object_ {
    public dynamic $point = null;
    public int $width = 0;
    public int $height = 0;
    public static bool $jci_Rectangle = false;

    public static function jclinit(): void {
        if (self::$jci_Rectangle) {
            return;
        }
        self::$jci_Rectangle = true;
    }

    public function initFields_Rectangle(): this {
        return $this;
    }
    public function jinit_Rectangle_3(dynamic $point, int $width, int $height): this {
        $this->jinit_Object_0();
        $this->initFields_Rectangle();
        $this->point = $point;
        $this->width = $width;
        $this->height = $height;
        return $this;
    }
    public function getPoint_0(): dynamic {
        return $this->point;
    }
    public function setPoint_1(dynamic $point): void {
        $this->point = $point;
    }
    public function getMaxX_0(): int {
        return \JR::i32($this->point->getX_0() + $this->width);
    }
    public function getMaxY_0(): int {
        return \JR::i32($this->point->getY_0() + $this->height);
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
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1($this->getPoint_0()->toString_0());
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        $stringBuffer->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->WIDTH_LABEL);
        $stringBuffer->appendint_1($this->getWidth_0());
        $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
        $stringBuffer->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->HEIGHT_LABEL);
        $stringBuffer->appendint_1($this->getHeight_0());
        $stringBuffer->append_1(' MaxX: ');
        $stringBuffer->appendint_1($this->getMaxX_0());
        $stringBuffer->append_1(' MaxY: ');
        $stringBuffer->appendint_1($this->getMaxY_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_Rectangle(): void {
    \org\allbinary\graphics\Rectangle::jclinit();
}

