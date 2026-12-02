// Generated Code Do Not Modify
namespace org\allbinary\animation;

class VectorAnimation extends \org\allbinary\animation\IndexedAnimation implements \org\allbinary\animation\VectorAnimationInterface {
    public dynamic $currentPoints = null;
    public dynamic $circularIndexUtil = null;
    public static bool $jci_VectorAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_VectorAnimation) {
            return;
        }
        self::$jci_VectorAnimation = true;
    }

    public function initFields_VectorAnimation(): this {
        $this->currentPoints = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_INT_ARRAY_ARRAY_ARRAY;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(0);
        return $this;
    }
    public static function createVectorAnimation_3(dynamic $currentPoints2, dynamic $basicColor, dynamic $animationBehavior): dynamic {
        $currentPoints = \JR::newArray3(1, \JR::alen($currentPoints2), 2, 0);
        $size = \JR::alen($currentPoints2);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $currentPoints->a[0]->a[$index]->a[0] = $currentPoints2->a[$index]->a[0];
            $currentPoints->a[0]->a[$index]->a[1] = $currentPoints2->a[$index]->a[1];
        }
        return (new \org\allbinary\animation\VectorAnimation())->jinit_VectorAnimation_3($currentPoints, $basicColor, $animationBehavior);
    }
    public function jinit_VectorAnimation_3(dynamic $currentPoints, dynamic $basicColor, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_VectorAnimation();
        $this->setPoints_1($currentPoints);
        $this->setBasicColorP_1($basicColor);
        return $this;
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $changed = false;
        if ((($this->getBasicColorP_0() === null) || ($this->getBasicColorP_0()->intValue_0() != $basicColor->intValue_0()))) {
            $changed = true;
        }
        parent::setBasicColorP_1($basicColor);
        if ($changed) {
            $this->updateModifiers_0();
        }
    }
    public function changeBasicColor_1(dynamic $basicColor): void {
        $changed = false;
        if ((($this->getChangeBasicColor_0() === null) || (\JV::intValue_0($this->getChangeBasicColor_0()) != $basicColor->intValue_0()))) {
            $changed = true;
        }
        parent::changeBasicColor_1($basicColor);
        if ($changed) {
            $this->updateModifiers_0();
        }
    }
    public function setAlpha_1(int $alpha): void {
        $changed = false;
        if (($this->alphaP != $alpha)) {
            $changed = true;
        }
        parent::setAlpha_1($alpha);
        if ($changed) {
            $this->updateModifiers_0();
        }
    }
    public function setScale_2(num $scaleX, num $scaleY): void {
    }
    public function setMaxScale_2(num $maxScaleX, num $maxScaleY): void {
    }
    public function updateModifiers_0(): void {
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
    }
    public function getSize_0(): int {
        return \JR::alen($this->currentPoints);
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function nextFrame_0(): void {
        $this->circularIndexUtil->next_0();
    }
    public function previousFrame_0(): void {
        $this->circularIndexUtil->previous_0();
    }
    public function paintVectors_3(dynamic $graphics, int $x, int $y): void {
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
        } catch (\Throwable $jxN71084) {
            $jcN71084 = \JR::caught($jxN71084);
            if (($jcN71084 is \java\lang\Exception)) {
                $e = $jcN71084;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'paintVectors', $e);
            } else {
                throw $jxN71084;
            }
        }
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->basicColor);
        $this->paintVectors_3($graphics, $x, $y);
    }
    public function getFrame_0(): int {
        return $this->circularIndexUtil->getIndex_0();
    }
    public function setFrame_1(int $index): void {
        $this->circularIndexUtil->setIndex_1($index);
    }
    public function getPoints_1(int $frame): dynamic {
        return $this->currentPoints->a[$frame];
    }
    public function setPoints_1(dynamic $currentPoints): void {
        $this->currentPoints = $currentPoints;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::alen($currentPoints));
    }
    public function getBasicColorP_0(): dynamic {
        return parent::getBasicColorP_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_VectorAnimation(): void {
    \org\allbinary\animation\VectorAnimation::jclinit();
}

