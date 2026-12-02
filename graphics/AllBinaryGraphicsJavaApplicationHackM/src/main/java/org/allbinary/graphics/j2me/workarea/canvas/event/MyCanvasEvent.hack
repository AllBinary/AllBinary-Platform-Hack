// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\canvas\event;

class MyCanvasEvent extends \java\util\EventObject {
    public static bool $jci_MyCanvasEvent = false;

    public static function jclinit(): void {
        if (self::$jci_MyCanvasEvent) {
            return;
        }
        self::$jci_MyCanvasEvent = true;
    }

    public function initFields_MyCanvasEvent(): this {
        return $this;
    }
    public function jinit_MyCanvasEvent_1(dynamic $source): this {
        $this->jinit_EventObject_1($source);
        $this->initFields_MyCanvasEvent();
        return $this;
    }
    public function getSource_0(): dynamic {
        return parent::getSource_0();
    }
    public function toString_0(): dynamic {
        return parent::toString_0();
    }
    public function getCommand_0(): dynamic {
        $myEventSource = $this->getSource_0();
        return $myEventSource->getCommand_0();
    }
    public function getTreeNode_0(): dynamic {
        $myEventSource = $this->getSource_0();
        return $myEventSource->getTreeNode_0();
    }
    public function getAngle_0(): num {
        $myEventSource = $this->getSource_0();
        return $myEventSource->getAngle_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_MyCanvasEvent(): void {
    \org\allbinary\graphics\j2me\workarea\canvas\event\MyCanvasEvent::jclinit();
}

