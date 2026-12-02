// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture;

class TouchMotionGestureFactory extends \java\lang\Object_ {
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $UP = null;
    public dynamic $DOWN = null;
    public dynamic $PRESSED = null;
    public dynamic $RELEASED = null;
    public dynamic $DIAGONAL_DOWN_RIGHT = null;
    public dynamic $DIAGONAL_DOWN_LEFT = null;
    public dynamic $DIAGONAL_UP_RIGHT = null;
    public dynamic $DIAGONAL_UP_LEFT = null;
    public dynamic $SCROLL_UP = null;
    public dynamic $SCROLL_DOWN = null;
    public dynamic $NO_MOTION = null;
    public dynamic $LAST_MOTION = null;
    public static bool $jci_TouchMotionGestureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TouchMotionGestureFactory) {
            return;
        }
        self::$jci_TouchMotionGestureFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_TouchMotionGestureFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\gesture\TouchMotionGestureFactory())->jinit_TouchMotionGestureFactory_0();
        }
        return self::$instance;
    }
    public function jinit_TouchMotionGestureFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchMotionGestureFactory();
        $MAX = \org\allbinary\game\input\InputFactory::getInstance_0()->MAX;
        $this->LEFT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 3), 'Left Touch');
        $this->RIGHT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 4), 'Right Touch');
        $this->UP = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 5), 'Up Touch');
        $this->DOWN = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 6), 'Down Touch');
        $this->PRESSED = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 7), 'Screen Press');
        $this->RELEASED = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 8), 'Released');
        $this->DIAGONAL_DOWN_RIGHT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 9), 'Diagonal Dn R');
        $this->DIAGONAL_DOWN_LEFT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 10), 'Diagonal Dn L');
        $this->DIAGONAL_UP_RIGHT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 11), 'Diagonal Up R');
        $this->DIAGONAL_UP_LEFT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 12), 'Diagonal Up L');
        $this->SCROLL_UP = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 13), 'Scroll Up');
        $this->SCROLL_DOWN = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 14), 'Scroll Down');
        $this->NO_MOTION = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 2), 'No Motion');
        $this->LAST_MOTION = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 19), 'Last Motion');
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchMotionGestureFactory(): void {
    \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::jclinit();
}

