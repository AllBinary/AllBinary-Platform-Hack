// Generated Code Do Not Modify
namespace org\allbinary\animation\image;

class ImageArraySpecialAnimation extends \org\allbinary\animation\image\ImageArrayAnimation implements \org\allbinary\animation\special\SpecialAnimationInterface {
    public dynamic $timeDelayHelper = null;
    public int $loopCount = 0;
    public int $loopCountTotal = 0;
    public static bool $jci_ImageArraySpecialAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_ImageArraySpecialAnimation) {
            return;
        }
        self::$jci_ImageArraySpecialAnimation = true;
    }

    public function initFields_ImageArraySpecialAnimation(): this {
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(270);
        $this->loopCount = 0;
        $this->loopCountTotal = 1;
        return $this;
    }
    public function jinit_ImageArraySpecialAnimation_2(dynamic $imageArray, dynamic $animationBehavior): this {
        $this->jinit_ImageArrayAnimation_2($imageArray, $animationBehavior);
        $this->initFields_ImageArraySpecialAnimation();
        $this->reset_0();
        return $this;
    }
    public function getLoopCount_0(): int {
        return $this->loopCount;
    }
    public function setLastFrame_0(): void {
        $this->circularIndexUtil->setIndex_1(\JR::i32($this->circularIndexUtil->getSize_0() - 1));
    }
    public function reset_0(): void {
        $this->setFrame_1(\JR::i32($this->getSize_0() - 1));
        $this->loopCount = 0;
    }
    public function nextFrame_0(): void {
        if (($this->getFrame_0() > 0)) {
            if ($this->timeDelayHelper->isTime_1(\org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0()->startTime)) {
                $this->previousFrame_0();
                if (($this->getFrame_0() == 0)) {
                    $this->loopCount = \JR::i32($this->loopCount + 1);
                }
            }
        }
    }
    public function isComplete_0(): bool {
        if ((($this->loopCount < $this->loopCountTotal) || ($this->getFrame_0() != 0))) {
            return false;
        } else {
            return true;
        }
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $x = \JR::i32(\org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0()->getLastHalfWidth_0() - (\JR::shr($this->getImage_1($this->circularIndexUtil->getIndex_0())->getWidth_0(), 1)));
        $y = 5;
        parent::paintXY_3($graphics, $x, $y);
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageArraySpecialAnimation(): void {
    \org\allbinary\animation\image\ImageArraySpecialAnimation::jclinit();
}

