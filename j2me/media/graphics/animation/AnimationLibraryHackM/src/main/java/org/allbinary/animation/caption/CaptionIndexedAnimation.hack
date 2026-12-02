// Generated Code Do Not Modify
namespace org\allbinary\animation\caption;

class CaptionIndexedAnimation extends \org\allbinary\animation\IndexedAnimation {
    public dynamic $animationInterface = null;
    public dynamic $movieIndexedAnimationInterface = null;
    public int $captionDx = 0;
    public int $captionDy = 0;
    public int $dx = 0;
    public int $dy = 0;
    public int $time = 0;
    public dynamic $END_EVENT = null;
    public dynamic $timeDelayHelper = null;
    public dynamic $player = null;
    public static bool $jci_CaptionIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_CaptionIndexedAnimation) {
            return;
        }
        self::$jci_CaptionIndexedAnimation = true;
    }

    public function initFields_CaptionIndexedAnimation(): this {
        return $this;
    }
    public function jinit_CaptionIndexedAnimation_9(dynamic $animationInterface, dynamic $movieIndexedAnimationInterface, dynamic $player, int $captionDx, int $captionDy, int $dx, int $dy, int $time, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_CaptionIndexedAnimation();
        $this->animationInterface = $animationInterface;
        $this->movieIndexedAnimationInterface = $movieIndexedAnimationInterface;
        $this->captionDx = $captionDx;
        $this->captionDy = $captionDy;
        $this->dx = $dx;
        $this->dy = $dy;
        $this->time = $time;
        $this->END_EVENT = (new \org\allbinary\logic\util\event\AllBinaryEventObject())->jinit_AllBinaryEventObject_1($this);
        $timePerFrame = \JR::idiv($this->time, $this->getSize_0());
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1($timePerFrame);
        $this->player = $player;
        $this->player->start_0();
        return $this;
    }
    public function nextFrame_0(): void {
        if ($this->timeDelayHelper->isTime_1(\org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0()->startTime)) {
            $this->movieIndexedAnimationInterface->nextFrame_0();
        }
        if ($this->isLastFrame_0()) {
            \org\allbinary\animation\AnimationEventHandler::getInstance_0()->fireEvent_1($this->END_EVENT);
        }
    }
    public function isLastFrame_0(): bool {
        if (($this->movieIndexedAnimationInterface->getFrame_0() == \JR::i32($this->getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    public function previousFrame_0(): void {
        $this->movieIndexedAnimationInterface->previousFrame_0();
    }
    public function setFrame_1(int $index): void {
        $this->movieIndexedAnimationInterface->setFrame_1($index);
    }
    public function getFrame_0(): int {
        return $this->movieIndexedAnimationInterface->getFrame_0();
    }
    public function getSize_0(): int {
        return $this->movieIndexedAnimationInterface->getSize_0();
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->animationInterface->paintXY_3($graphics, \JR::i32($x + $this->captionDx), \JR::i32($y + $this->captionDy));
        $this->movieIndexedAnimationInterface->paintXY_3($graphics, \JR::i32(\JR::i32($x + $this->captionDx) + $this->dx), \JR::i32(\JR::i32($y + $this->captionDy) + $this->dy));
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
        $this->animationInterface->paintThreedXYZ_4($graphics, \JR::i32($x + $this->captionDx), \JR::i32($y + $this->captionDy), $z);
        $this->movieIndexedAnimationInterface->paintThreedXYZ_4($graphics, \JR::i32(\JR::i32($x + $this->captionDx) + $this->dx), \JR::i32(\JR::i32($y + $this->captionDy) + $this->dy), $z);
    }
}

<<__DynamicallyCallable>>
function jclinit_CaptionIndexedAnimation(): void {
    \org\allbinary\animation\caption\CaptionIndexedAnimation::jclinit();
}

