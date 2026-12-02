// Generated Code Do Not Modify
namespace org\allbinary\game\input\event;

class GameKeyEventFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public int $TOUCH_BUTTON_SOURCE_ID = 0;
    public int $MOTION_GESTURE_SOURCE_ID = 0;
    public int $MAX_SOURCES = 0;
    public dynamic $ARRAY = null;
    public static bool $jci_GameKeyEventFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameKeyEventFactory) {
            return;
        }
        self::$jci_GameKeyEventFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_GameKeyEventFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->TOUCH_BUTTON_SOURCE_ID = 2;
        $this->MOTION_GESTURE_SOURCE_ID = 3;
        $this->MAX_SOURCES = 4;
        $this->ARRAY = \JR::newArray2($this->MAX_SOURCES, \org\allbinary\game\input\InputFactory::getInstance_0()->MAX, null);
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\game\input\event\GameKeyEventFactory())->jinit_GameKeyEventFactory_0();
        }
        return self::$instance;
    }
    public function jinit_GameKeyEventFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_GameKeyEventFactory();
        return $this;
    }
    public function init_0(): void {
        $nullUtil = \org\allbinary\logic\NullUtil::getInstance_0();
        $size = \org\allbinary\game\input\InputFactory::getInstance_0()->MAX;
        $index = $this->MAX_SOURCES;
        for (; (\JR::preIncI(inout $index, -1, 'INT') >= 0); ) {
            $index2 = $size;
            for (; (\JR::preIncI(inout $index2, -1, 'INT') >= 0); ) {
                $this->ARRAY->a[$index]->a[$index2] = \org\allbinary\game\input\event\GameKeyEvent::createEvent_3($nullUtil->NULL_OBJECT, $index, $index2);
            }
        }
    }
    public function getInstanceForKey_2(dynamic $anyType, int $key): dynamic {
        $gameKeyEvent = $this->ARRAY->a[$anyType->getSourceId_0()]->a[$key];
        return $gameKeyEvent;
    }
    public function getInstanceForInput_2(dynamic $anyType, dynamic $input): dynamic {
        $gameKeyEvent = $this->ARRAY->a[$anyType->getSourceId_0()]->a[$input->getId_0()];
        return $gameKeyEvent;
    }
}

<<__DynamicallyCallable>>
function jclinit_GameKeyEventFactory(): void {
    \org\allbinary\game\input\event\GameKeyEventFactory::jclinit();
}

