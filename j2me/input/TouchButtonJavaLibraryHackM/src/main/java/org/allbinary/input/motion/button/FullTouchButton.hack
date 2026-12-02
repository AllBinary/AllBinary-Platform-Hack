// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class FullTouchButton extends \org\allbinary\input\motion\button\TouchButton {
    public static bool $jci_FullTouchButton = false;

    public static function jclinit(): void {
        if (self::$jci_FullTouchButton) {
            return;
        }
        self::$jci_FullTouchButton = true;
    }

    public function initFields_FullTouchButton(): this {
        return $this;
    }
    public static function createButton_6(dynamic $touchButtonInput, dynamic $touchButtonResource, dynamic $rawRectangle, dynamic $cellPosition, int $xBorder, int $yBorder): dynamic {
        return (new \org\allbinary\input\motion\button\FullTouchButton())->jinit_FullTouchButton_7($touchButtonInput, \org\allbinary\animation\FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance_0()->get_1($touchButtonResource->RESOURCE)->getInstance_1(0), \org\allbinary\animation\FeaturedAnimationInterfaceFactoryInterfaceFactory::getInstance_0()->get_1($touchButtonResource->HINT)->getInstance_1(0), $rawRectangle, $cellPosition, $xBorder, $yBorder);
    }
    public function jinit_FullTouchButton_7(dynamic $touchButtonInput, dynamic $animationInterface, dynamic $hintAnimationInterface, dynamic $rawRectangle, dynamic $cellPosition, int $xBorder, int $yBorder): this {
        $this->jinit_TouchButton_7($touchButtonInput, $animationInterface, $hintAnimationInterface, $rawRectangle, $cellPosition, $xBorder, $yBorder);
        $this->initFields_FullTouchButton();
        return $this;
    }
    public function updateRectangle_0(): void {
        try {
            $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
            $x = \JR::i32($this->rawRectangle->getWidth_0() * $this->cellPositionP->getColumn_0());
            $y = \JR::i32($this->rawRectangle->getHeight_0() * $this->cellPositionP->getRow_0());
            $this->rectangleP = (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3($pointFactory->createXY_2($x, $y), \JR::arith('PLUS', $this->rawRectangle->getWidth_0(), (\JR::arith('MULTIPLY', 2, $this->xBorder))), \JR::arith('PLUS', $this->rawRectangle->getHeight_0(), (\JR::arith('MULTIPLY', 2, $this->yBorder))));
            $point = $this->rectangleP->getPoint_0();
            $this->animationX = \JR::arith('PLUS', $point->getX_0(), $this->xBorder);
            $this->animationY = \JR::arith('PLUS', $point->getY_0(), $this->yBorder);
            $this->hintAnimationY = \JR::shr(\JR::arith('MINUS', $this->animationY, $this->rectangleP->getHeight_0()), 1);
        } catch (\Throwable $jxN68785) {
            $jcN68785 = \JR::caught($jxN68785);
            if (($jcN68785 is \java\lang\Exception)) {
                $e = $jcN68785;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'updateRectangle', $e);
            } else {
                throw $jxN68785;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_FullTouchButton(): void {
    \org\allbinary\input\motion\button\FullTouchButton::jclinit();
}

