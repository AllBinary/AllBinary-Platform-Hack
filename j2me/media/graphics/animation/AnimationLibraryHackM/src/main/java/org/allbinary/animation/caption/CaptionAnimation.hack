// Generated Code Do Not Modify
namespace org\allbinary\animation\caption;

class CaptionAnimation extends \org\allbinary\animation\Animation {
    public dynamic $animationInterface = null;
    public dynamic $overlayAnimationInterface = null;
    public int $captionDx = 0;
    public int $captionDy = 0;
    public int $dx = 0;
    public int $dy = 0;
    public static bool $jci_CaptionAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_CaptionAnimation) {
            return;
        }
        self::$jci_CaptionAnimation = true;
    }

    public function initFields_CaptionAnimation(): this {
        return $this;
    }
    public function jinit_CaptionAnimation_6(dynamic $animationInterface, dynamic $overlayAnimationInterface, int $captionDx, int $captionDy, int $dx, int $dy): this {
        $this->jinit_Animation_0();
        $this->initFields_CaptionAnimation();
        $this->animationInterface = $animationInterface;
        $this->overlayAnimationInterface = $overlayAnimationInterface;
        $this->captionDx = $captionDx;
        $this->captionDy = $captionDy;
        $this->dx = $dx;
        $this->dy = $dy;
        return $this;
    }
    public function nextFrame_0(): void {
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->animationInterface->paintXY_3($graphics, \JR::i32($x + $this->captionDx), \JR::i32($y + $this->captionDy));
        $this->overlayAnimationInterface->paintXY_3($graphics, \JR::i32(\JR::i32($x + $this->captionDx) + $this->dx), \JR::i32(\JR::i32($y + $this->captionDy) + $this->dy));
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
        $this->animationInterface->paintThreedXYZ_4($graphics, \JR::i32($x + $this->captionDx), \JR::i32($y + $this->captionDy), $z);
        $this->overlayAnimationInterface->paintThreedXYZ_4($graphics, \JR::i32(\JR::i32($x + $this->captionDx) + $this->dx), \JR::i32(\JR::i32($y + $this->captionDy) + $this->dy), $z);
    }
}

<<__DynamicallyCallable>>
function jclinit_CaptionAnimation(): void {
    \org\allbinary\animation\caption\CaptionAnimation::jclinit();
}

