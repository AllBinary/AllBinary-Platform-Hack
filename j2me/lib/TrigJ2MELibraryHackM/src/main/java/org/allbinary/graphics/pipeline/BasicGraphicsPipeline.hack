// Generated Code Do Not Modify
namespace org\allbinary\graphics\pipeline;

class BasicGraphicsPipeline extends \java\lang\Object_ {
    public dynamic $pointBasicArrayList = null;
    public dynamic $noDecimalTrigTable = null;
    public static bool $jci_BasicGraphicsPipeline = false;

    public static function jclinit(): void {
        if (self::$jci_BasicGraphicsPipeline) {
            return;
        }
        self::$jci_BasicGraphicsPipeline = true;
    }

    public function initFields_BasicGraphicsPipeline(): this {
        $this->noDecimalTrigTable = \org\allbinary\math\NoDecimalTrigTable::getInstance_0();
        return $this;
    }
    public function jinit_BasicGraphicsPipeline_1(dynamic $points): this {
        $this->jinit_Object_0();
        $this->initFields_BasicGraphicsPipeline();
        $this->pointBasicArrayList = $points;
        return $this;
    }
    public function setInitMatrix_1(dynamic $points): void {
        $this->pointBasicArrayList = $points;
    }
    public function createMatrix_0(): void {
    }
    public function translate_2(int $x, int $y): void {
        $newBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = $this->pointBasicArrayList->size_0();
        $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
        $secondPoint = \JR::nul();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $secondPoint = $this->pointBasicArrayList->objectArray->a[$index];
            if (($secondPoint->getX_0() != 1000)) {
                $newBasicArrayList->add_1($pointFactory->createXY_2(\JR::i32($secondPoint->getX_0() + $x), \JR::i32($secondPoint->getY_0() + $y)));
            } else {
                $newBasicArrayList->add_1($secondPoint);
            }
        }
        $this->pointBasicArrayList = $newBasicArrayList;
    }
    public function rotateToAngle_1(dynamic $angle): void {
        $this->rotate_1($angle->getValue_0());
    }
    public function rotate_1(int $angle): void {
        $newBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $secondPoint = \JR::nul();
        $y = 0;
        $secondX = 0;
        $secondY = 0;
        $point = \JR::nul();
        $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
        $size = $this->pointBasicArrayList->size_0();
        $sin = 0;
        $cos = 0;
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $secondPoint = $this->pointBasicArrayList->objectArray->a[$index];
            if (($secondPoint->getX_0() != 1000)) {
                $sin = $this->noDecimalTrigTable->sin_1($angle);
                $cos = $this->noDecimalTrigTable->cos_1($angle);
                $y = \JR::lmul($secondPoint->getY_0(), $sin);
                $secondX = \JR::lsub((\JR::lmul($secondPoint->getX_0(), $cos)), $y);
                $secondY = \JR::ladd((\JR::lmul($secondPoint->getX_0(), $sin)), (\JR::lmul($secondPoint->getY_0(), $cos)));
                $point = $pointFactory->createXY_2(\JR::idiv(\JR::i32($secondX), 10000), \JR::idiv(\JR::i32($secondY), 10000));
                $newBasicArrayList->add_1($point);
            } else {
                $newBasicArrayList->add_1($secondPoint);
            }
        }
        $this->pointBasicArrayList = $newBasicArrayList;
    }
    public function mirror_1(int $width): void {
        $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
        $halfWidth = (\JR::shr($width, 1));
        $newBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $secondPoint = \JR::nul();
        $newX = 0;
        $point = \JR::nul();
        $size = $this->pointBasicArrayList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $secondPoint = $this->pointBasicArrayList->objectArray->a[$index];
            if (($secondPoint->getX_0() != 1000)) {
                $newX = 0;
                if (($secondPoint->getX_0() > $halfWidth)) {
                    $newX = \JR::i32($halfWidth - (\JR::i32($secondPoint->getX_0() - $halfWidth)));
                } else {
                    $newX = \JR::i32($halfWidth + (\JR::i32($halfWidth - $secondPoint->getX_0())));
                }
                $point = $pointFactory->createXY_2($newX, $secondPoint->getY_0());
                $newBasicArrayList->add_1($point);
            } else {
                $newBasicArrayList->add_1($secondPoint);
            }
        }
        $this->pointBasicArrayList = $newBasicArrayList;
    }
    public function getMatrix_0(): dynamic {
        return $this->pointBasicArrayList;
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicGraphicsPipeline(): void {
    \org\allbinary\graphics\pipeline\BasicGraphicsPipeline::jclinit();
}

