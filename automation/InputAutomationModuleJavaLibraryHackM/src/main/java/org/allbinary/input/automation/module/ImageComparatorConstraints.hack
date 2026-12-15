// Generated Code Do Not Modify
namespace org\allbinary\input\automation\module;

class ImageComparatorConstraints extends \java\lang\Object_ implements \org\allbinary\media\image\comparison\ImageComparatorConstraintsInterface {
    public dynamic $logUtil = null;
    public dynamic $avoidVector = null;
    public int $maxNonMatchingPixelDeltas = 0;
    public int $doImageComparisonEveryNthFrame = 0;
    public static bool $jci_ImageComparatorConstraints = false;

    public static function jclinit(): void {
        if (self::$jci_ImageComparatorConstraints) {
            return;
        }
        self::$jci_ImageComparatorConstraints = true;
    }

    public function initFields_ImageComparatorConstraints(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_ImageComparatorConstraints_1(int $doImageComparisonEveryNthFrame): this {
        $this->jinit_Object_0();
        $this->initFields_ImageComparatorConstraints();
        $this->doImageComparisonEveryNthFrame = $doImageComparisonEveryNthFrame;
        $this->setAvoidVector_1((new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0());
        return $this;
    }
    public function getAvoidVector_0(): dynamic {
        return $this->avoidVector;
    }
    public function isColorAllowed_3(int $frame, dynamic $point, dynamic $color): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function isCollisionWithAvoidRectangles_1_Rectangle(dynamic $rectangle): bool {
        $isCollsionWithAvoidRectangles = false;
        $avoidVector = $this->getAvoidVector_0();
        $size = $avoidVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $avoidRectangle = $avoidVector->get_1($index);
            if (\org\allbinary\collision\RectangleCollisionUtil::isCollision_2($avoidRectangle, $rectangle)) {
                $isCollsionWithAvoidRectangles = true;
            }
        }
        return $isCollsionWithAvoidRectangles;
    }
    public function isCollisionWithAvoidRectangles_1_GPoint(dynamic $point): bool {
        $isCollsionWithAvoidRectangles = false;
        $avoidVector = $this->getAvoidVector_0();
        $size = $avoidVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $avoidRectangle = $avoidVector->get_1($index);
            if (\org\allbinary\collision\RectangleCollisionUtil::isCollision_2($avoidRectangle, $point)) {
                $isCollsionWithAvoidRectangles = true;
                break;
            }
        }
        return $isCollsionWithAvoidRectangles;
    }
    public function setAvoidVector_1(dynamic $avoidVector): void {
        $this->avoidVector = $avoidVector;
    }
    public function getMaxNonMatchingPixelDeltas_0(): int {
        return $this->maxNonMatchingPixelDeltas;
    }
    public function setMaxNonMatchingPixelDeltas_1(int $maxNonMatchingPixelDeltas): void {
        $this->maxNonMatchingPixelDeltas = $maxNonMatchingPixelDeltas;
    }
    public function isFrameAllowed_1(int $frame): bool {
        $remainder = (\JR::irem((\JR::i32($frame + 1)), $this->doImageComparisonEveryNthFrame));
        $this->logUtil->putF_3((((((' Frame: ' . ($frame)) . ' remainder: ') . ($remainder)) . ' this.doImageComparisonEveryNthFrame: ') . ($this->doImageComparisonEveryNthFrame)), $this, 'isCollisionWithAvoidRectangles');
        if (($remainder == 0)) {
            return true;
        } else {
            return false;
        }
    }
    public function isImageValid_1(dynamic $bufferedImage): bool {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
    public function log_0(): void {
        $avoidVector = $this->getAvoidVector_0();
        $size = $avoidVector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $avoidRectangle = $avoidVector->get_1($index);
            $this->logUtil->putF_3(('Avoid Rectangle: ' . \JR::str($avoidRectangle)), $this, 'log');
        }
    }
    public function isCollisionWithAvoidRectangles_1(dynamic $a1): bool {
        if ((\JR::isA($a1, 'Rectangle') || $a1 === null)) {
            return $this->isCollisionWithAvoidRectangles_1_Rectangle($a1);
        }
        if ((\JR::isA($a1, 'GPoint') || $a1 === null)) {
            return $this->isCollisionWithAvoidRectangles_1_GPoint($a1);
        }
        return $this->isCollisionWithAvoidRectangles_1_Rectangle($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageComparatorConstraints(): void {
    \org\allbinary\input\automation\module\ImageComparatorConstraints::jclinit();
}

