// Generated Code Do Not Modify
namespace org\allbinary\media\image\comparison\motion;

class MotionRectangle extends \java\lang\Object_ implements \java\lang\Cloneable {
    public dynamic $rectangle = null;
    public dynamic $pixelDeltaVector = null;
    public static bool $jci_MotionRectangle = false;

    public static function jclinit(): void {
        if (self::$jci_MotionRectangle) {
            return;
        }
        self::$jci_MotionRectangle = true;
    }

    public function initFields_MotionRectangle(): this {
        return $this;
    }
    public function jinit_MotionRectangle_1(dynamic $rectangle): this {
        $this->jinit_Object_0();
        $this->initFields_MotionRectangle();
        $this->setRectangle_1($rectangle);
        $this->setPixelDeltaVector_1((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
        return $this;
    }
    public function getRectangle_0(): dynamic {
        return $this->rectangle;
    }
    public function setRectangle_1(dynamic $rectangle): void {
        $this->rectangle = $rectangle;
    }
    public function getPixelDeltaVector_0(): dynamic {
        return $this->pixelDeltaVector;
    }
    public function setPixelDeltaVector_1(dynamic $pixelDeltaVector): void {
        $this->pixelDeltaVector = $pixelDeltaVector;
    }
    public function clone_0(): dynamic {
        $motionRectangle = (new \org\allbinary\media\image\comparison\motion\MotionRectangle())->jinit_MotionRectangle_1($this->getRectangle_0()->clone_0());
        $motionRectangle->setPixelDeltaVector_1($this->getPixelDeltaVector_0()->clone_0());
        return $motionRectangle;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionRectangle(): void {
    \org\allbinary\media\image\comparison\motion\MotionRectangle::jclinit();
}

