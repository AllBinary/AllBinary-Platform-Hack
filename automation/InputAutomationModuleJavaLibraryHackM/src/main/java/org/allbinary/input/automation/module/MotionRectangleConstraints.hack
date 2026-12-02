// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module;

class MotionRectangleConstraints extends \java\lang\Object_ implements \org\allbinary\media\image\comparison\motion\MotionRectangleConstraintsInterface {
    public dynamic $minDimension = null;
    public dynamic $maxDimension = null;
    public int $maxMotionRectangles = 0;
    public int $minArea = 0;
    public static bool $jci_MotionRectangleConstraints = false;

    public static function jclinit(): void {
        if (self::$jci_MotionRectangleConstraints) {
            return;
        }
        self::$jci_MotionRectangleConstraints = true;
    }

    public function initFields_MotionRectangleConstraints(): this {
        return $this;
    }
    public function jinit_MotionRectangleConstraints_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MotionRectangleConstraints();
        return $this;
    }
    public function getMinDimension_0(): dynamic {
        return $this->minDimension;
    }
    public function getMaxDimension_0(): dynamic {
        return $this->maxDimension;
    }
    public function isTooSmall_1(dynamic $rectangle): bool {
        if ((($rectangle->width < $this->getMinDimension_0()->width) || ($rectangle->height < $this->getMinDimension_0()->height))) {
            return true;
        } else {
            return false;
        }
    }
    public function isAreaTooSmall_1(dynamic $rectangle): bool {
        if ((\JR::i32($rectangle->width * $rectangle->height) < $this->getMinArea_0())) {
            return true;
        } else {
            return false;
        }
    }
    public function isTooBig_1(dynamic $rectangle): bool {
        if ((($rectangle->width > $this->getMaxDimension_0()->width) || ($rectangle->height > $this->getMaxDimension_0()->height))) {
            return true;
        } else {
            return false;
        }
    }
    public function isValid_3(dynamic $frame, dynamic $bufferedImage, dynamic $rectangle): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function setMinDimension_1(dynamic $minDimension): void {
        $this->minDimension = $minDimension;
    }
    public function setMaxDimension_1(dynamic $maxDimension): void {
        $this->maxDimension = $maxDimension;
    }
    public function getMaxMotionRectangles_0(): int {
        return $this->maxMotionRectangles;
    }
    public function setMaxMotionRectangles_1(int $maxMotionRectangles): void {
        $this->maxMotionRectangles = $maxMotionRectangles;
    }
    public function getMinArea_0(): int {
        return $this->minArea;
    }
    public function setMinArea_1(int $minArea): void {
        $this->minArea = $minArea;
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionRectangleConstraints(): void {
    \org\allbinary\input\automation\module\MotionRectangleConstraints::jclinit();
}

