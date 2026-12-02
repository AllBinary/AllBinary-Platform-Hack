// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class SimultaneousCompoundIndexedAnimation extends \org\allbinary\animation\IndexedAnimation {
    public dynamic $animationInterfaceArray = null;
    public static bool $jci_SimultaneousCompoundIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_SimultaneousCompoundIndexedAnimation) {
            return;
        }
        self::$jci_SimultaneousCompoundIndexedAnimation = true;
    }

    public function initFields_SimultaneousCompoundIndexedAnimation(): this {
        return $this;
    }
    public function jinit_SimultaneousCompoundIndexedAnimation_2(dynamic $animationInterfaceArray, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_SimultaneousCompoundIndexedAnimation();
        $this->animationInterfaceArray = $animationInterfaceArray;
        return $this;
    }
    public function setFrame_1(int $frameIndex): void {
        $indexedAnimation = \JR::nul();
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $indexedAnimation = $this->animationInterfaceArray->a[$index];
            $indexedAnimation->setFrame_1($frameIndex);
        }
    }
    public function getFrame_0(): int {
        $indexedAnimation = $this->animationInterfaceArray->a[0];
        return $indexedAnimation->getFrame_0();
    }
    public function getSize_0(): int {
        $indexedAnimation = $this->animationInterfaceArray->a[0];
        return $indexedAnimation->getSize_0();
    }
    public function previousFrame_0(): void {
        $indexedAnimation = \JR::nul();
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $indexedAnimation = $this->animationInterfaceArray->a[$index];
            $indexedAnimation->previousFrame_0();
        }
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function nextFrame_0(): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->nextFrame_0();
        }
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $size = \JR::alen($this->animationInterfaceArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->animationInterfaceArray->a[$index]->paintXY_3($graphics, $x, $y);
        }
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
        $size = \JR::alen($this->animationInterfaceArray);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $this->animationInterfaceArray->a[$index]->paintThreedXYZ_4($graphics, $x, $y, $z);
        }
    }
    public function getAnimationInterfaceArray_0(): dynamic {
        return $this->animationInterfaceArray;
    }
    public function setAnimationInterfaceArray_1(dynamic $animationInterfaceArray): void {
        $this->animationInterfaceArray = $animationInterfaceArray;
    }
}

<<__DynamicallyCallable>>
function jclinit_SimultaneousCompoundIndexedAnimation(): void {
    \org\allbinary\animation\compound\SimultaneousCompoundIndexedAnimation::jclinit();
}

