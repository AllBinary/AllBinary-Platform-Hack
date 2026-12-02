// Generated Code Do Not Modify
namespace org\allbinary\layer;

class Layer extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public int $x = 0;
    public int $y = 0;
    public int $z = 0;
    public int $width = 0;
    public int $height = 0;
    public bool $visible = false;
    public static bool $jci_Layer = false;
    public static dynamic $ID = null;

    public static function jclinit(): void {
        if (self::$jci_Layer) {
            return;
        }
        self::$jci_Layer = true;
        self::$ID = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(0);
    }

    public function initFields_Layer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->z = 3;
        $this->visible = true;
        return $this;
    }
    public function jinit_Layer_2(int $width, int $height): this {
        $this->jinit_Object_0();
        $this->initFields_Layer();
        $this->setLayerWidth_1($width);
        $this->setLayerHeight_1($height);
        return $this;
    }
    public function setPosition_3(int $x, int $y, int $z): void {
        $this->x = $x;
        $this->y = $y;
        $this->z = $z;
    }
    public function moveDXY_2(int $dx, int $dy): void {
        $this->x = \JR::i32($this->x + $dx);
        $this->y = \JR::i32($this->y + $dy);
    }
    public function moveDXYZ_3(int $dx, int $dy, int $dz): void {
        $this->x = \JR::i32($this->x + $dx);
        $this->y = \JR::i32($this->y + $dy);
        $this->z = \JR::i32($this->z + $dz);
    }
    public function getXP_0(): int {
        return $this->x;
    }
    public function getYP_0(): int {
        return $this->y;
    }
    public function getZP_0(): int {
        return $this->z;
    }
    public function getWidth_0(): int {
        return $this->width;
    }
    public function getHeight_0(): int {
        return $this->height;
    }
    public function getDepth_0(): int {
        return 0;
    }
    public function setVisible_1(bool $visible): void {
        $this->visible = $visible;
    }
    public function isVisible_0(): bool {
        return $this->visible;
    }
    public function paint_1(dynamic $graphics): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $canvasStrings = \org\allbinary\graphics\displayable\CanvasStrings::getInstance_0();
        $this->logUtil->putF_3($commonStrings->NOT_IMPLEMENTED, $this, $canvasStrings->PAINT);
    }
    public function setLayerWidth_1(int $width): void {
        if (($width < 0)) {
            throw \JR::t((new \java\lang\IllegalArgumentException())->jinit_IllegalArgumentException_0());
        }
        $this->width = $width;
    }
    public function setLayerHeight_1(int $height): void {
        if (($height < 0)) {
            throw \JR::t((new \java\lang\IllegalArgumentException())->jinit_IllegalArgumentException_0());
        }
        $this->height = $height;
    }
    public function toStringAppend_1(dynamic $stringBuffer): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_Layer(): void {
    \org\allbinary\layer\Layer::jclinit();
}

