// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\tools\event;

class MyGraphicItemEvent extends \java\util\EventObject {
    public static bool $jci_MyGraphicItemEvent = false;

    public static function jclinit(): void {
        if (self::$jci_MyGraphicItemEvent) {
            return;
        }
        self::$jci_MyGraphicItemEvent = true;
    }

    public function initFields_MyGraphicItemEvent(): this {
        return $this;
    }
    public function jinit_MyGraphicItemEvent_1(dynamic $source): this {
        $this->jinit_EventObject_1($source);
        $this->initFields_MyGraphicItemEvent();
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
function jclinit_MyGraphicItemEvent(): void {
    \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEvent::jclinit();
}

