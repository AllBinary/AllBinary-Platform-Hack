// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorBaseRotationAnimation extends \org\allbinary\animation\RotationAnimation implements \org\allbinary\animation\VectorAnimationInterface {
    public dynamic $currentPoints = null;
    public static bool $jci_VectorBaseRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_VectorBaseRotationAnimation) {
            return;
        }
        self::$jci_VectorBaseRotationAnimation = true;
    }

    public function initFields_VectorBaseRotationAnimation(): this {
        $this->currentPoints = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY_ARRAY;
        return $this;
    }
    public function jinit_VectorBaseRotationAnimation_4(dynamic $angleInfo, dynamic $currentPoints, dynamic $basicColor, dynamic $animationBehavior): this {
        $this->jinit_RotationAnimation_3($angleInfo, \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::idiv(360, $angleInfo->getAngleIncrementInfo_0()->getAngleIncrement_0())), $animationBehavior);
        $this->initFields_VectorBaseRotationAnimation();
        $this->setPoints_1($currentPoints);
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
    }
    public function getFrame_0(): int {
        return $this->circularIndexUtil->getIndex_0();
    }
    public function setFrame_1(int $index): void {
        $this->circularIndexUtil->setIndex_1($index);
    }
    public function nextFrame_0(): void {
        $this->circularIndexUtil->next_0();
    }
    public function previousFrame_0(): void {
        $this->circularIndexUtil->previous_0();
    }
    public function getSize_0(): int {
        return \JR::alen($this->currentPoints);
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->basicColor);
        try {
            $nextPointX = 0;
            $nextPointY = 0;
            $nextPoint = \JR::nul();
            $point = \JR::nul();
            $currentPointsFrame = $this->currentPoints->a[$this->circularIndexUtil->getIndex_0()];
            $size = \JR::alen($currentPointsFrame);
            $index = \JR::i32($size - 2);
            while ((\JR::preIncI(inout $index, -1, 'INT') >= 0)) {
                $nextPoint = $currentPointsFrame->a[$index];
                $point = $currentPointsFrame->a[\JR::i32($index + 1)];
                $nextPointX = $nextPoint->a[0];
                $nextPointY = $nextPoint->a[1];
                if (($nextPointX != 1000)) {
                    $graphics->drawLine_4(\JR::i32($point->a[0] + $x), \JR::i32($point->a[1] + $y), \JR::i32($nextPointX + $x), \JR::i32($nextPointY + $y));
                } else {
                    $index = \JR::i32($index - 1);
                }
            }
        } catch (\Throwable $jxN69618) {
            $jcN69618 = \JR::caught($jxN69618);
            if (($jcN69618 is \java\lang\Exception)) {
                $e = $jcN69618;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'paintVectors', $e);
            } else {
                throw $jxN69618;
            }
        }
    }
    public function getPoints_1(int $frame): dynamic {
        return $this->currentPoints->a[$frame];
    }
    public function setPoints_1(dynamic $currentPoints): void {
        $this->currentPoints = $currentPoints;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::alen($this->currentPoints));
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        parent::setBasicColorP_1($basicColor);
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorBaseRotationAnimation(): void {
    \org\allbinary\animation\VectorBaseRotationAnimation::jclinit();
}

