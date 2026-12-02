// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class NoMenuInputProcessor extends \org\allbinary\game\displayable\canvas\BasicMenuInputProcessor {
    public static bool $jci_NoMenuInputProcessor = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NoMenuInputProcessor) {
            return;
        }
        self::$jci_NoMenuInputProcessor = true;
        self::$SINGLETON = (new \org\allbinary\game\displayable\canvas\NoMenuInputProcessor())->jinit_NoMenuInputProcessor_0();
    }

    public function initFields_NoMenuInputProcessor(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_NoMenuInputProcessor_0(): this {
        $this->jinit_BasicMenuInputProcessor_3(\org\allbinary\util\BasicArrayListUtil::getInstance_0()->getImmutableInstance_0(), -1, \javax\microedition\lcdui\NullCanvas::$NULL_CANVAS);
        $this->initFields_NoMenuInputProcessor();
        return $this;
    }
    public function onDownGameKeyEvent_1(dynamic $gameKeyEvent): void {
    }
    public function onUpGameKeyEvent_1(dynamic $gameKeyEvent): void {
    }
    public function onMotionGestureEvent_1(dynamic $motionGestureEvent): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_NoMenuInputProcessor(): void {
    \org\allbinary\game\displayable\canvas\NoMenuInputProcessor::jclinit();
}

