// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class PreGameLockablePaintable extends \org\allbinary\graphics\form\LockablePaintable {
    public int $halfWidth = 0;
    public dynamic $paintableForm = null;
    public static bool $jci_PreGameLockablePaintable = false;

    public static function jclinit(): void {
        if (self::$jci_PreGameLockablePaintable) {
            return;
        }
        self::$jci_PreGameLockablePaintable = true;
    }

    public function initFields_PreGameLockablePaintable(): this {
        return $this;
    }
    public function jinit_PreGameLockablePaintable_2(dynamic $paintableForm, int $lockedIndex): this {
        $this->jinit_LockablePaintable_1($lockedIndex);
        $this->initFields_PreGameLockablePaintable();
        $this->paintableForm = $paintableForm;
        $this->halfWidth = \JR::idiv(\org\allbinary\image\GameFeatureImageCacheFactory::getInstance_0()->getWithKey_1(\org\allbinary\logic\system\security\licensing\LockedResources::getInstance_0()->LOCKED_DEMO_GAME_FEATURE_RESOURCE)->getWidth_0(), 2);
        return $this;
    }
    public function paint_4(dynamic $graphics, int $currentIndex, int $x, int $y): void {
        if ((\org\allbinary\logic\system\security\licensing\LockedUtil::getInstance_0()->isLocked_0() && ($this->getPaintableForm_0()->getSelectedIndex_0() >= $this->getLockedIndex_0()))) {
            $this->getAnimation_0()->paintXY_3($graphics, \JR::i32($this->getPaintableForm_0()->getDx_0() - $this->halfWidth), \JR::i32($this->getPaintableForm_0()->getDy_0() + 34));
        }
    }
    public function getPaintableForm_0(): dynamic {
        return $this->paintableForm;
    }
}

<<__DynamicallyCallable>>
function jclinit_PreGameLockablePaintable(): void {
    \org\allbinary\game\displayable\canvas\PreGameLockablePaintable::jclinit();
}

