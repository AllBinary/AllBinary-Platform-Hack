// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageUnifierCell extends \java\lang\Object_ {
    public dynamic $width = null;
    public dynamic $height = null;
    public static bool $jci_ImageUnifierCell = false;

    public static function jclinit(): void {
        if (self::$jci_ImageUnifierCell) {
            return;
        }
        self::$jci_ImageUnifierCell = true;
    }

    public function initFields_ImageUnifierCell(): this {
        return $this;
    }
    public function jinit_ImageUnifierCell_2(dynamic $width, dynamic $height): this {
        $this->jinit_Object_0();
        $this->initFields_ImageUnifierCell();
        $this->setWidth_1($width);
        $this->setHeight_1($height);
        return $this;
    }
    public function getWidth_0(): dynamic {
        return $this->width;
    }
    public function setWidth_1(dynamic $width): void {
        $this->width = $width;
    }
    public function getHeight_0(): dynamic {
        return $this->height;
    }
    public function setHeight_1(dynamic $height): void {
        $this->height = $height;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageUnifierCell(): void {
    \org\allbinary\media\image\ImageUnifierCell::jclinit();
}

