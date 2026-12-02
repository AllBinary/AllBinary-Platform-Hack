// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class CompoundIndexedAnimation extends \org\allbinary\animation\IndexedAnimation implements \org\allbinary\animation\compound\CompoundAnimationInterface {
    public dynamic $circularIndexUtil = null;
    public dynamic $animationInterfaceArray = null;
    public static bool $jci_CompoundIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_CompoundIndexedAnimation) {
            return;
        }
        self::$jci_CompoundIndexedAnimation = true;
    }

    public function initFields_CompoundIndexedAnimation(): this {
        return $this;
    }
    public function jinit_CompoundIndexedAnimation_2(dynamic $animationInterfaceArray, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_CompoundIndexedAnimation();
        $this->animationInterfaceArray = $animationInterfaceArray;
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(\JR::alen($this->animationInterfaceArray));
        return $this;
    }
    public function setFrame_1(int $index): void {
        $indexedAnimation = $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()];
        $indexedAnimation->setFrame_1($index);
    }
    public function getFrame_0(): int {
        $indexedAnimation = $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()];
        return $indexedAnimation->getFrame_0();
    }
    public function getSize_0(): int {
        $indexedAnimation = $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()];
        return $indexedAnimation->getSize_0();
    }
    public function previousFrame_0(): void {
        $indexedAnimation = $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()];
        $indexedAnimation->previousFrame_0();
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function nextFrame_0(): void {
        $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()]->nextFrame_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()]->paintXY_3($graphics, $x, $y);
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
        $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()]->paintThreedXYZ_4($graphics, $x, $y, $z);
    }
    public function getCurrentAnimation_0(): dynamic {
        return $this->animationInterfaceArray->a[$this->circularIndexUtil->getIndex_0()];
    }
    public function nextAnimation_0(): void {
        $frame = $this->getFrame_0();
        $this->circularIndexUtil->next_0();
        $this->setFrame_1($frame);
    }
    public function previousAnimation_0(): void {
        $frame = $this->getFrame_0();
        $this->circularIndexUtil->previous_0();
        $this->setFrame_1($frame);
    }
    public function setAnimation_1(int $index): void {
        $frame = $this->getFrame_0();
        $this->circularIndexUtil->setIndex_1($index);
        $this->setFrame_1($frame);
    }
    public function getAnimationInterfaceArray_0(): dynamic {
        return $this->animationInterfaceArray;
    }
    public function setAnimationInterfaceArray_1(dynamic $animationInterfaceArray): void {
        $this->animationInterfaceArray = $animationInterfaceArray;
    }
    public function set_1(dynamic $gl): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->set_1($gl);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CompoundIndexedAnimation(): void {
    \org\allbinary\animation\compound\CompoundIndexedAnimation::jclinit();
}

