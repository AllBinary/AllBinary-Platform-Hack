// Generated Code Do Not Modify
namespace org\allbinary\animation;

class IndexedAnimation extends \org\allbinary\animation\Animation implements \org\allbinary\animation\IndexedAnimationInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $animationBehaviorP = null;
    public static bool $jci_IndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_IndexedAnimation) {
            return;
        }
        self::$jci_IndexedAnimation = true;
    }

    public function initFields_IndexedAnimation(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_IndexedAnimation_1(dynamic $animationBehavior): this {
        $this->jinit_Animation_0();
        $this->initFields_IndexedAnimation();
        $this->animationBehaviorP = $animationBehavior;
        return $this;
    }
    public function getAnimationBehavior_0(): dynamic {
        return $this->animationBehaviorP;
    }
    public function reset_0(): void {
        $this->animationBehaviorP->reset_0();
        $this->setFrame_1(0);
    }
    public function setFrame_1(int $index): void {
    }
    public function getFrame_0(): int {
        return 0;
    }
    public function getAnimationSize_0(): int {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
    public function getSize_0(): int {
        return 0;
    }
    public function previousFrame_0(): void {
    }
    public function isLastFrame_0(): bool {
        if (($this->getFrame_0() == \JR::i32($this->getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function setState_1(dynamic $indexedAnimation): void {
        $this->setFrame_1($indexedAnimation->getFrame_0());
        $this->setDx_1($indexedAnimation->getDx_0());
        $this->setDy_1($indexedAnimation->getDy_0());
    }
    public function getWidth_0(): int {
        return 0;
    }
    public function getHeight_0(): int {
        return 0;
    }
}

<<__DynamicallyCallable>>
function jclinit_IndexedAnimation(): void {
    \org\allbinary\animation\IndexedAnimation::jclinit();
}

