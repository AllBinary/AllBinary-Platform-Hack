// Generated Code Do Not Modify
namespace org\allbinary\bounds;

class LayerBounds extends \java\lang\Object_ implements \org\allbinary\bounds\event\BoundsChangeEventListener {
    public dynamic $logUtil = null;
    public dynamic $rectangle = null;
    public static bool $jci_LayerBounds = false;

    public static function jclinit(): void {
        if (self::$jci_LayerBounds) {
            return;
        }
        self::$jci_LayerBounds = true;
    }

    public function initFields_LayerBounds(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_LayerBounds_1(dynamic $rectangle): this {
        $this->jinit_Object_0();
        $this->initFields_LayerBounds();
        $this->rectangle = $rectangle;
        return $this;
    }
    public function getRectangleP_0(): dynamic {
        return $this->rectangle;
    }
    public function visit_1(dynamic $boundsVisitorInterface): void {
    }
    public function onEvent_1(dynamic $eventObject): void {
        \org\allbinary\logic\communication\log\ForcedLogUtil::log_2(\org\allbinary\logic\util\event\EventStrings::getInstance_0()->PERFORMANCE_MESSAGE, $this);
    }
    public function onBoundsChangeEvent_1(dynamic $boundsChangeEvent): void {
        $this->rectangle = $boundsChangeEvent->getRectangle_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_LayerBounds(): void {
    \org\allbinary\bounds\LayerBounds::jclinit();
}

