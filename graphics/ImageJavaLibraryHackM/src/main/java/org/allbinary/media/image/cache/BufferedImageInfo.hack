// Generated Code Do Not Modify
namespace org\allbinary\media\image\cache;

class BufferedImageInfo extends \java\lang\Object_ {
    public int $width = 0;
    public int $height = 0;
    public int $type = 0;
    public static bool $jci_BufferedImageInfo = false;

    public static function jclinit(): void {
        if (self::$jci_BufferedImageInfo) {
            return;
        }
        self::$jci_BufferedImageInfo = true;
    }

    public function initFields_BufferedImageInfo(): this {
        return $this;
    }
    public function jinit_BufferedImageInfo_3(int $width, int $height, int $type): this {
        $this->jinit_Object_0();
        $this->initFields_BufferedImageInfo();
        $this->width = $width;
        $this->height = $height;
        $this->type = $type;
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
    public function getType_0(): int {
        return $this->type;
    }
    public function setType_1(int $type): void {
        $this->type = $type;
    }
    public function toString_0(): dynamic {
        $commonLabels = \org\allbinary\string\CommonLabels::getInstance_0();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('BufferedImageInfo -');
        $stringBuffer->append_1($commonLabels->WIDTH_LABEL);
        $stringBuffer->appendint_1($this->getWidth_0());
        $stringBuffer->append_1($commonLabels->HEIGHT_LABEL);
        $stringBuffer->appendint_1($this->getHeight_0());
        $stringBuffer->append_1(' Type: ');
        $stringBuffer->appendint_1($this->getType_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BufferedImageInfo(): void {
    \org\allbinary\media\image\cache\BufferedImageInfo::jclinit();
}

