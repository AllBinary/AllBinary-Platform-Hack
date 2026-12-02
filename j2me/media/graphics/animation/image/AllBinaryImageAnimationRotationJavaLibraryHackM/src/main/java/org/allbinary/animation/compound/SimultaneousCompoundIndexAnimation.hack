// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class SimultaneousCompoundIndexAnimation extends \org\allbinary\animation\IndexedAnimation {
    public dynamic $animationInterfaceArray = null;
    public static bool $jci_SimultaneousCompoundIndexAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_SimultaneousCompoundIndexAnimation) {
            return;
        }
        self::$jci_SimultaneousCompoundIndexAnimation = true;
    }

    public function initFields_SimultaneousCompoundIndexAnimation(): this {
        return $this;
    }
    public function jinit_SimultaneousCompoundIndexAnimation_2(dynamic $animationInterfaceArray, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_SimultaneousCompoundIndexAnimation();
        $this->animationInterfaceArray = $animationInterfaceArray;
        return $this;
    }
    public function setFrame_1(int $frameIndex): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->setFrame_1($frameIndex);
        }
    }
    public function getFrame_0(): int {
        return $this->animationInterfaceArray->a[0]->getFrame_0();
    }
    public function getAnimationSize_0(): int {
        return $this->animationInterfaceArray->a[0]->getAnimationSize_0();
    }
    public function getSize_0(): int {
        return $this->animationInterfaceArray->a[0]->getSize_0();
    }
    public function previousFrame_0(): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->previousFrame_0();
        }
    }
    public function nextFrame_0(): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->nextFrame_0();
        }
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->paintXY_3($graphics, $x, $y);
        }
    }
    public function paintThreedXYZ_4(dynamic $graphics, int $x, int $y, int $z): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->paintThreedXYZ_4($graphics, $x, $y, $z);
        }
    }
    public function set_1(dynamic $gl): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->set_1($gl);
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
function jclinit_SimultaneousCompoundIndexAnimation(): void {
    \org\allbinary\animation\compound\SimultaneousCompoundIndexAnimation::jclinit();
}

