// Generated Code Do Not Modify
namespace org\allbinary\vector;

class VectorInfo extends \java\lang\Object_ {
    public int $width = 0;
    public int $height = 0;
    public dynamic $points = null;
    public int $totalFrames = 0;
    public static bool $jci_VectorInfo = false;

    public static function jclinit(): void {
        if (self::$jci_VectorInfo) {
            return;
        }
        self::$jci_VectorInfo = true;
    }

    public function initFields_VectorInfo(): this {
        return $this;
    }
    public function jinit_VectorInfo_4(int $width, int $height, dynamic $points, int $totalFrames): this {
        $this->jinit_Object_0();
        $this->initFields_VectorInfo();
        $this->width = $width;
        $this->height = $height;
        $this->points = $points;
        $this->totalFrames = $totalFrames;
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
    public function getPoints_0(): dynamic {
        return $this->points;
    }
    public function setPoints_1(dynamic $points): void {
        $this->points = $points;
    }
    public function getTotalFrames_0(): int {
        return $this->totalFrames;
    }
    public function setTotalFrames_1(int $totalFrames): void {
        $this->totalFrames = $totalFrames;
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorInfo(): void {
    \org\allbinary\vector\VectorInfo::jclinit();
}

