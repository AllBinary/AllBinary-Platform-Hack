// Generated Code Do Not Modify
namespace org\allbinary\animation\compound;

class SimultaneousCompoundRotationAnimation extends \org\allbinary\animation\RotationAnimation {
    public dynamic $animationInterfaceArray = null;
    public static bool $jci_SimultaneousCompoundRotationAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_SimultaneousCompoundRotationAnimation) {
            return;
        }
        self::$jci_SimultaneousCompoundRotationAnimation = true;
    }

    public function initFields_SimultaneousCompoundRotationAnimation(): this {
        return $this;
    }
    public function jinit_SimultaneousCompoundRotationAnimation_2(dynamic $animationInterfaceArray, dynamic $animationBehavior): this {
        $this->jinit_RotationAnimation_3(\org\allbinary\math\AngleInfo::getInstance_1(\org\allbinary\math\AngleFactory::getInstance_0()->QUARTER_TOTAL_ANGLE), \org\allbinary\util\CircularIndexUtil::createInstance_1(4), $animationBehavior);
        $this->initFields_SimultaneousCompoundRotationAnimation();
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
    public function previousRotation_0(): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->previousRotation_0();
        }
    }
    public function nextRotation_0(): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->nextRotation_0();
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
    public function setFrameByDirection_1(dynamic $direction): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->setFrameByDirection_1($direction);
        }
    }
    public function setFrameToAngle_1(dynamic $angle): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->setFrameToAngle_1($angle);
        }
    }
    public function adjustFrameToAngle_1(dynamic $newAngle): void {
        $this->adjustFrame_1($newAngle->getValue_0());
    }
    public function adjustFrame_1(int $angle): void {
        $index = \JR::alen($this->animationInterfaceArray);
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $this->animationInterfaceArray->a[$index]->adjustFrame_1($angle);
        }
    }
    public function getAngleInfoP_0(): dynamic {
        return $this->animationInterfaceArray->a[0]->getAngleInfoP_0();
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
function jclinit_SimultaneousCompoundRotationAnimation(): void {
    \org\allbinary\animation\compound\SimultaneousCompoundRotationAnimation::jclinit();
}

