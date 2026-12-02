// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchButton extends \org\allbinary\graphics\paint\Paintable {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $touchButtonInput = null;
    public dynamic $animationInterface = null;
    public dynamic $rawRectangle = null;
    public int $xBorder = 0;
    public int $yBorder = 0;
    public dynamic $rectangle = null;
    public dynamic $cellPosition = null;
    public int $animationX = 0;
    public int $animationY = 0;
    public static bool $jci_TouchButton = false;

    public static function jclinit(): void {
        if (self::$jci_TouchButton) {
            return;
        }
        self::$jci_TouchButton = true;
    }

    public function initFields_TouchButton(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->rectangle = \org\allbinary\graphics\RectangleFactory::$SINGLETON;
        return $this;
    }
    public function jinit_TouchButton_6(dynamic $touchButtonInput, dynamic $animationInterface, dynamic $rawRectangle, dynamic $cellPosition, int $xBorder, int $yBorder): this {
        $this->jinit_Paintable_0();
        $this->initFields_TouchButton();
        $this->touchButtonInput = $touchButtonInput;
        $this->animationInterface = $animationInterface;
        $this->rawRectangle = $rawRectangle;
        $this->cellPosition = $cellPosition;
        $this->xBorder = $xBorder;
        $this->yBorder = $yBorder;
        $this->updateRectangle_0();
        $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Created: ')->append_1($this->toString_0())->toString_0(), $this, $this->commonStrings->CONSTRUCTOR);
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->animationInterface->paintXY_3($graphics, $this->animationX, $this->animationY);
    }
    public function updateRectangle_0(): void {
        try {
            $x = \JR::i32($this->rawRectangle->getWidth_0() * $this->cellPosition->getColumn_0());
            $y = \JR::i32($this->rawRectangle->getHeight_0() * $this->cellPosition->getRow_0());
            $pointFactory = \org\allbinary\graphics\PointFactory::getInstance_0();
            $this->rectangle = (new \org\allbinary\graphics\Rectangle())->jinit_Rectangle_3($pointFactory->createXY_2(\JR::i32($x + $this->xBorder), \JR::i32($y + $this->yBorder)), $this->rawRectangle->getWidth_0(), $this->rawRectangle->getHeight_0());
            $point = $this->rectangle->getPoint_0();
            $this->animationX = $point->getX_0();
            $this->animationY = $point->getY_0();
        } catch (\Throwable $jxN70696) {
            $jcN70696 = \JR::caught($jxN70696);
            if (($jcN70696 is \java\lang\Exception)) {
                $e = $jcN70696;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'updateRectangle', $e);
            } else {
                throw $jxN70696;
            }
        }
    }
    public function getCellPositionP_0(): dynamic {
        return $this->cellPosition;
    }
    public function getRectangleP_0(): dynamic {
        return $this->rectangle;
    }
    public function getTouchButtonInput_0(): dynamic {
        return $this->touchButtonInput;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $stringBuffer->append_1('TouchButton: ');
        $stringBuffer->append_1($stringUtil->toString_1($this->rectangle));
        $stringBuffer->append_1(' CellPosition: ');
        $stringBuffer->append_1($stringUtil->toString_1($this->cellPosition));
        $stringBuffer->append_1(' xBorder: ');
        $stringBuffer->appendint_1($this->xBorder);
        $stringBuffer->append_1(' yBorder: ');
        $stringBuffer->appendint_1($this->yBorder);
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchButton(): void {
    \org\allbinary\input\motion\button\TouchButton::jclinit();
}

