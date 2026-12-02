// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture;

class TrackballMotionGestureFactory extends \java\lang\Object_ {
    public dynamic $LEFT = null;
    public dynamic $RIGHT = null;
    public dynamic $UP = null;
    public dynamic $DOWN = null;
    public static bool $jci_TrackballMotionGestureFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_TrackballMotionGestureFactory) {
            return;
        }
        self::$jci_TrackballMotionGestureFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_TrackballMotionGestureFactory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\input\motion\gesture\TrackballMotionGestureFactory())->jinit_TrackballMotionGestureFactory_0();
        }
        return self::$instance;
    }
    public function jinit_TrackballMotionGestureFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TrackballMotionGestureFactory();
        $MAX = \org\allbinary\game\input\InputFactory::getInstance_0()->MAX;
        $this->LEFT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 26), 'L Trackball');
        $this->RIGHT = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 27), 'R Trackball');
        $this->UP = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 28), 'Up Trackball');
        $this->DOWN = (new \org\allbinary\input\motion\gesture\MotionGestureInput())->jinit_MotionGestureInput_2(\JR::i32($MAX - 29), 'D Trackball');
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_TrackballMotionGestureFactory(): void {
    \org\allbinary\input\motion\gesture\TrackballMotionGestureFactory::jclinit();
}

