// Generated Code Do Not Modify
namespace org\allbinary\animation\image\sprite;

class SpriteIndexedAnimation extends \org\allbinary\animation\IndexedAnimation implements \org\allbinary\graphics\color\ColorCompositeInterface {
    public dynamic $sprite = null;
    public dynamic $image = null;
    public dynamic $basicColorArray = null;
    public static bool $jci_SpriteIndexedAnimation = false;

    public static function jclinit(): void {
        if (self::$jci_SpriteIndexedAnimation) {
            return;
        }
        self::$jci_SpriteIndexedAnimation = true;
    }

    public function initFields_SpriteIndexedAnimation(): this {
        return $this;
    }
    public function jinit_SpriteIndexedAnimation_4(dynamic $sprite, dynamic $image, dynamic $basicColorArray, dynamic $animationBehavior): this {
        $this->jinit_IndexedAnimation_1($animationBehavior);
        $this->initFields_SpriteIndexedAnimation();
        $this->sprite = $sprite;
        $this->image = $image;
        $this->basicColorArray = $basicColorArray;
        if (((\JR::alen($this->basicColorArray) != 0) && ($this->getSize_0() != \JR::alen($this->basicColorArray)))) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->TOTAL_LABEL)->appendint_1($this->getSize_0())->append_1('!=')->appendint_1(\JR::alen($this->basicColorArray))->toString_0()));
        }
        return $this;
    }
    public function getAnimationSize_0(): int {
        return $this->getSize_0();
    }
    public function setBasicColorP_1(dynamic $basicColor): void {
        $index = 0;
        for (; ($index < \JR::alen($this->basicColorArray)); $index = \JR::i32($index + 1)) {
            if (($basicColor === $this->basicColorArray->a[$index])) {
                $this->setFrame_1($index);
                break;
            }
        }
    }
    public function getBasicColorP_0(): dynamic {
        if ((\JR::alen($this->basicColorArray) < $this->getFrame_0())) {
            return $this->basicColorArray->a[$this->getFrame_0()];
        } else {
            return \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->WHITE;
        }
    }
    public function paintFrame_4(dynamic $graphics, int $frame, int $x, int $y): void {
        $this->setFrame_1($frame);
        $this->sprite->setPosition_2($x, $y);
        $this->sprite->paint_1($graphics);
    }
    public function paintXY_3(dynamic $graphics, int $x, int $y): void {
        $this->sprite->setPosition_2($x, $y);
        $this->sprite->paint_1($graphics);
    }
    public function paint_1(dynamic $graphics): void {
        $this->sprite->paint_1($graphics);
    }
    public function nextFrame_0(): void {
        $this->sprite->nextFrame_0();
    }
    public function previousFrame_0(): void {
        $this->sprite->prevFrame_0();
    }
    public function getSize_0(): int {
        return $this->sprite->getRawFrameCount_0();
    }
    public function setFrame_1(int $frame): void {
        $this->sprite->setFrame_1($frame);
    }
    public function getFrame_0(): int {
        return $this->sprite->getFrame_0();
    }
    public function isLastFrame_0(): bool {
        if (($this->sprite->getFrame_0() == \JR::i32($this->getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    public function getLastFrame_0(): int {
        return $this->getSize_0();
    }
    public function setSequence_1(dynamic $sequence): void {
    }
    public function getSequence_0(): dynamic {
        return \org\allbinary\logic\math\PrimitiveIntUtil::getArrayInstance_0();
    }
    public function close_0(): void {
    }
    public function finalize_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_SpriteIndexedAnimation(): void {
    \org\allbinary\animation\image\sprite\SpriteIndexedAnimation::jclinit();
}

