// Generated Code Do Not Modify
namespace org\allbinary\logic\control\contraints\size;

class TwoDimensionalConstraint extends \java\lang\Object_ implements \org\allbinary\logic\control\contraints\size\TwoDimensionalConstraintInterface {
    public dynamic $widthSizeConstraintInterface = null;
    public dynamic $heightSizeConstraintInterface = null;
    public static bool $jci_TwoDimensionalConstraint = false;

    public static function jclinit(): void {
        if (self::$jci_TwoDimensionalConstraint) {
            return;
        }
        self::$jci_TwoDimensionalConstraint = true;
    }

    public function initFields_TwoDimensionalConstraint(): this {
        return $this;
    }
    public function jinit_TwoDimensionalConstraint_1(dynamic $node): this {
        $this->jinit_Object_0();
        $this->initFields_TwoDimensionalConstraint();
        return $this;
    }
    public function getHeight_0(): dynamic {
        return $this->heightSizeConstraintInterface;
    }
    public function getWidth_0(): dynamic {
        return $this->widthSizeConstraintInterface;
    }
    public function setHeight_1(dynamic $heightSizeConstraintInterface): void {
        $this->heightSizeConstraintInterface = $heightSizeConstraintInterface;
    }
    public function setWidth_1(dynamic $widthSizeConstraintInterface): void {
        $this->widthSizeConstraintInterface = $widthSizeConstraintInterface;
    }
}

<<__DynamicallyCallable>>
function jclinit_TwoDimensionalConstraint(): void {
    \org\allbinary\logic\control\contraints\size\TwoDimensionalConstraint::jclinit();
}

