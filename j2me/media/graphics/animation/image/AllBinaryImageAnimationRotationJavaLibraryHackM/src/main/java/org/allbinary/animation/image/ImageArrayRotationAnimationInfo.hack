// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageArrayRotationAnimationInfo extends \java\lang\Object_ {
    public dynamic $imageArray = null;
    public int $angleIncrement = 0;
    public int $totalAngle = 0;
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_ImageArrayRotationAnimationInfo = false;

    public static function jclinit(): void {
        if (self::$jci_ImageArrayRotationAnimationInfo) {
            return;
        }
        self::$jci_ImageArrayRotationAnimationInfo = true;
    }

    public function initFields_ImageArrayRotationAnimationInfo(): this {
        return $this;
    }
    public function jinit_ImageArrayRotationAnimationInfo_5(dynamic $imageArray, int $angleIncrement, int $totalAngle, int $dx, int $dy): this {
        $this->jinit_Object_0();
        $this->initFields_ImageArrayRotationAnimationInfo();
        $this->imageArray = $imageArray;
        $this->angleIncrement = $angleIncrement;
        $this->totalAngle = $totalAngle;
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function setImageArray_1(dynamic $imageArray): void {
        $this->imageArray = $imageArray;
    }
    public function getImageArray_0(): dynamic {
        return $this->imageArray;
    }
    public function getAngleInfoP_0(): dynamic {
        return \org\allbinary\math\AngleInfo::getInstance_1(\JR::i16($this->angleIncrement));
    }
    public function setTotalAngle_1(int $totalAngle): void {
        $this->totalAngle = $totalAngle;
    }
    public function getTotalAngle_0(): int {
        return $this->totalAngle;
    }
    public function setDx_1(int $dx): void {
        $this->dx = $dx;
    }
    public function getDx_0(): int {
        return $this->dx;
    }
    public function setDy_1(int $dy): void {
        $this->dy = $dy;
    }
    public function getDy_0(): int {
        return $this->dy;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArrayRotationAnimationInfo(): void {
    \org\allbinary\animation\image\ImageArrayRotationAnimationInfo::jclinit();
}

