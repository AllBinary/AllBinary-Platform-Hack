// Generated Code Do Not Modify
namespace org\allbinary\input\motion\gesture\observer;

class MotionEventFactory extends \java\lang\Object_ implements \org\allbinary\logic\util\event\AllBinaryEventObjectFactoryInterface {
    public dynamic $source = null;
    public int $id = 0;
    public static bool $jci_MotionEventFactory = false;
    public static int $index = 0;

    public static function jclinit(): void {
        if (self::$jci_MotionEventFactory) {
            return;
        }
        self::$jci_MotionEventFactory = true;
    }

    public function initFields_MotionEventFactory(): this {
        return $this;
    }
    public function jinit_MotionEventFactory_2(dynamic $source, int $id): this {
        $this->jinit_Object_0();
        $this->initFields_MotionEventFactory();
        $this->source = $source;
        $this->id = $id;
        self::$index = \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->LAST_MOTION->getId_0();
        return $this;
    }
    public function getInstance_0(): dynamic {
        $inputFactory = \org\allbinary\game\input\InputFactory::getInstance_0();
        $input = $inputFactory->getInstanceById_1((() ==> { $jt = self::$index; self::$index = \JR::i32($jt + 1); return $jt; })());
        if ((\JR::same($input, $inputFactory->NO_INPUT))) {
            return (new \org\allbinary\input\motion\gesture\observer\MotionGestureEvent())->jinit_MotionGestureEvent_3($this->source, $this->id, \org\allbinary\input\motion\gesture\TouchMotionGestureFactory::getInstance_0()->NO_MOTION);
        } else {
            return (new \org\allbinary\input\motion\gesture\observer\MotionGestureEvent())->jinit_MotionGestureEvent_3($this->source, $this->id, $input);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MotionEventFactory(): void {
    \org\allbinary\input\motion\gesture\observer\MotionEventFactory::jclinit();
}

