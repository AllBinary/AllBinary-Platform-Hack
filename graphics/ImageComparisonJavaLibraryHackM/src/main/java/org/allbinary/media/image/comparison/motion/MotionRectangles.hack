// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison\motion;

class MotionRectangles extends \java\lang\Object_ {
    public dynamic $name = null;
    public dynamic $rectangleVector = null;
    public dynamic $imageComparisonResult = null;
    public int $MAX_PIXEL_DISTANCE_THRESHOLD = 0;
    public static bool $jci_MotionRectangles = false;

    public static function jclinit(): void {
        if (self::$jci_MotionRectangles) {
            return;
        }
        self::$jci_MotionRectangles = true;
    }

    public function initFields_MotionRectangles(): this {
        $this->MAX_PIXEL_DISTANCE_THRESHOLD = 2;
        return $this;
    }
    public function jinit_MotionRectangles_2(dynamic $name, dynamic $imageComparisonResult): this {
        $this->jinit_Object_0();
        $this->initFields_MotionRectangles();
        $this->name = $name;
        $this->setImageComparisonResult_1($imageComparisonResult);
        $this->setVector_1((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
        return $this;
    }
    public function getVector_0(): dynamic {
        return $this->rectangleVector;
    }
    public function setVector_1(dynamic $rectangleVector): void {
        $this->rectangleVector = $rectangleVector;
    }
    public function getName_0(): dynamic {
        return $this->name;
    }
    public function getImageComparisonResult_0(): dynamic {
        return $this->imageComparisonResult;
    }
    public function setImageComparisonResult_1(dynamic $imageComparisonResult): void {
        $this->imageComparisonResult = $imageComparisonResult;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionRectangles(): void {
    \org\allbinary\media\image\comparison\motion\MotionRectangles::jclinit();
}

