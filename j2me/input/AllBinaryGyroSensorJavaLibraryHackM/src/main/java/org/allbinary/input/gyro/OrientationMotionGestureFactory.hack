// Generated Code Do Not Modify
namespace org\allbinary\input\gyro;

class OrientationMotionGestureFactory extends \java\lang\Object_ {
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $UP = null;
    public dynamic $DOWN = null;
    public dynamic $ROLL_LEFT = null;
    public dynamic $ROLL_RIGHT = null;
    public static bool $jci_OrientationMotionGestureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_OrientationMotionGestureFactory) {
            return;
        }
        self::$jci_OrientationMotionGestureFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_OrientationMotionGestureFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\gyro\OrientationMotionGestureFactory())->jinit_OrientationMotionGestureFactory_0();
        }
        return self::$instance;
    }
    public function jinit_OrientationMotionGestureFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OrientationMotionGestureFactory();
        $MAX = \org\allbinary\game\input\InputFactory::getInstance_0()->MAX;
        $this->LEFT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 20), 'Left Orient');
        $this->RIGHT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 21), 'Right Orient');
        $this->UP = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 22), 'Up Orient');
        $this->DOWN = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 23), 'Down Orient');
        $this->ROLL_LEFT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 24), 'Roll Left');
        $this->ROLL_RIGHT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 25), 'Roll Right');
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_OrientationMotionGestureFactory(): void {
    \org\allbinary\input\gyro\OrientationMotionGestureFactory::jclinit();
}

