// Generated Code Do Not Modify
namespace org\allbinary\animation\special;

class TitleAnimation extends \org\allbinary\animation\special\SpecialAnimation {
    public dynamic $systemWrapper = null;
    public num $deltaX = 0.0;
    public num $deltaY = 0.0;
    public num $deltaZ = 0.0;
    public dynamic $basicColorArray = null;
    public dynamic $dxArray = null;
    public dynamic $dyArray = null;
    public int $widthP = 0;
    public dynamic $animationInterfaceArray = null;
    public int $sizeP = 0;
    public int $y = 0;
    public int $lastFrameStartTime = 0;
    public dynamic $displayInfoSingleton = null;
    public dynamic $CLEAR_COLOR = null;
    public static bool $jci_TitleAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_TitleAnimation) {
            return;
        }
        self::$jci_TitleAnimation = true;
    }

    public function initFields_TitleAnimation(): this {
        $this->systemWrapper = \org\allbinary\logic\ABSystemWrapper::getInstance_0();
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->CLEAR_COLOR = \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->CLEAR_COLOR;
        return $this;
    }
    public static function createAnimation_6(dynamic $animationInterfaceArray, dynamic $basicColorArray, dynamic $dxArray, dynamic $dyArray, int $y, int $width): dynamic {
        return (new \org\allbinary\animation\special\TitleAnimation())->jinit_TitleAnimation_7($animationInterfaceArray, $basicColorArray, $dxArray, $dyArray, $y, $width, (new \org\allbinary\animation\IndexedAnimationBehavior())->jinit_IndexedAnimationBehavior_2(1, 250));
    }
    public function jinit_TitleAnimation_7(dynamic $animationInterfaceArray, dynamic $basicColorArray, dynamic $dxArray, dynamic $dyArray, int $y, int $width, dynamic $animationBehavior): this {
        $this->jinit_SpecialAnimation_1($animationBehavior);
        $this->initFields_TitleAnimation();
        $this->lastFrameStartTime = $this->systemWrapper->currentTimeMillis_0();
        $this->animationInterfaceArray = $animationInterfaceArray;
        $this->sizeP = \JR::alen($this->animationInterfaceArray);
        $this->basicColorArray = $basicColorArray;
        $this->dxArray = $dxArray;
        $this->dyArray = $dyArray;
        $this->y = $y;
        $this->widthP = $width;
        $this->reset_0();
        return $this;
    }
    public function nextFrame_0(): void {
        $currentTime = $this->systemWrapper->currentTimeMillis_0();
        $totalTimeElapsed = \JR::lsub($currentTime, $this->lastFrameStartTime);
        $indexedAnimationBehavior = $this->getAnimationBehavior_0();
        if (($totalTimeElapsed > $indexedAnimationBehavior->frameDelayTime)) {
            $this->previousFrame_0();
            $this->lastFrameStartTime = $currentTime;
        }
        if (($this->animationInterfaceArray->a[0]->getFrame_0() == 0)) {
            $indexedAnimationBehavior->loopIndex = \JR::i32($indexedAnimationBehavior->loopIndex + 1);
        }
    }
    public function isComplete_0(): bool {
        $indexedAnimationBehavior = $this->getAnimationBehavior_0();
        if (((($indexedAnimationBehavior->loopTotal == -1) || ($indexedAnimationBehavior->loopIndex < $indexedAnimationBehavior->loopTotal)) || ($this->getFrame_0() != 0))) {
            return false;
        } else {
            return true;
        }
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function getSize_0(): int {
        return $this->animationInterfaceArray->a[0]->getSize_0();
    }
    public function getFrame_0(): int {
        return $this->animationInterfaceArray->a[0]->getFrame_0();
    }
    public function setFrame_1(int $frame): void {
        $index = 0;
        for (; ($index < $this->sizeP); $index = \JR::i32($index + 1)) {
            $this->animationInterfaceArray->a[$index]->setFrame_1($frame);
        }
    }
    public function setLastFrame_0(): void {
        $this->setFrame_1(\JR::i32($this->getSize_0() - 1));
    }
    public function reset_0(): void {
        $this->setLastFrame_0();
        $indexedAnimationBehavior = ($this->getAnimationBehavior_0());
        $indexedAnimationBehavior->reset_0();
    }
    public function previousFrame_0(): void {
        $index = 0;
        for (; ($index < $this->sizeP); $index = \JR::i32($index + 1)) {
            $this->animationInterfaceArray->a[$index]->previousFrame_0();
        }
    }
    public function paintFrameXY_4(dynamic $graphics, int $frame, int $x, int $y): void {
        $this->setFrame_1($frame);
        $this->paintXY_3($graphics, $x, $y);
    }
    public function paintXY_3(dynamic $graphics, int $ax, int $ay): void {
        $x = 0;
        if (($this->widthP != \java\lang\Integer::$MIN_VALUE)) {
            $x = (\JR::idiv((\JR::i32($this->displayInfoSingleton->getLastWidth_0() - $this->widthP)), 2));
        }
        $deltaX = 0;
        $deltaY = 0;
        $index = 0;
        for (; ($index < $this->sizeP); $index = \JR::i32($index + 1)) {
            $deltaX = \JR::i32($this->dxArray->a[$index] + $x);
            $deltaY = \JR::i32($this->dyArray->a[$index] + $this->y);
            if (($this->basicColorArray->a[$index] !== $this->CLEAR_COLOR)) {
                $this->basicSetColorUtil->setBasicColorP_2($graphics, $this->basicColorArray->a[$index]);
            }
            $this->animationInterfaceArray->a[$index]->paintXY_3($graphics, $deltaX, $deltaY);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_TitleAnimation(): void {
    \org\allbinary\animation\special\TitleAnimation::jclinit();
}

