// Generated Code Do Not Modify
namespace org\allbinary\graphics\j2me\workarea\tools\event;

class MyGraphicItemEventService extends \java\lang\Object_ {
    public static bool $jci_MyGraphicItemEventService = false;
    public static dynamic $listenerList = null;
    public static dynamic $DELETE = 'delete';
    public static dynamic $DESELECT = 'deselect';
    public static dynamic $SELECT = 'select';
    public static dynamic $DUPLICATE = 'duplicate';
    public static dynamic $ROTATE = 'rotate';

    public static function jclinit(): void {
        if (self::$jci_MyGraphicItemEventService) {
            return;
        }
        self::$jci_MyGraphicItemEventService = true;
        self::$listenerList = (new \javax\swing\event\EventListenerList())->jinit_EventListenerList_0();
    }

    public function initFields_MyGraphicItemEventService(): this {
        return $this;
    }
    public function jinit_MyGraphicItemEventService_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MyGraphicItemEventService();
        return $this;
    }
    public static function addListener_1(dynamic $listener): void {
        self::$listenerList->add_2((\JR::getClass($listener)), $listener);
    }
    public static function removeListener_1(dynamic $listener): void {
        self::$listenerList->remove_2((\JR::getClass($listener)), $listener);
    }
    public static function fire_1(dynamic $evt): void {
        $listeners = self::$listenerList->getListenerList_0();
        $i = 0;
        for (; ($i < \JR::alen($listeners)); $i = \JR::i32($i + 2)) {
            if ((\JR::same($listeners->a[$i], \JR::getClass($listeners->a[\JR::i32($i + 1)])))) {
                if ((\JS::compareTo_1($evt->getCommand_0(), self::$SELECT) == 0)) {
                    ($listeners->a[\JR::i32($i + 1)])->highlight_1($evt);
                } else if ((\JS::compareTo_1($evt->getCommand_0(), self::$DESELECT) == 0)) {
                    ($listeners->a[\JR::i32($i + 1)])->deselect_1($evt);
                } else if ((\JS::compareTo_1($evt->getCommand_0(), self::$DELETE) == 0)) {
                    ($listeners->a[\JR::i32($i + 1)])->delete_1($evt);
                } else if ((\JS::compareTo_1($evt->getCommand_0(), self::$DUPLICATE) == 0)) {
                    ($listeners->a[\JR::i32($i + 1)])->duplicate_1($evt);
                } else if ((\JS::compareTo_1($evt->getCommand_0(), self::$ROTATE) == 0)) {
                    ($listeners->a[\JR::i32($i + 1)])->rotate_1($evt);
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_MyGraphicItemEventService(): void {
    \org\allbinary\graphics\j2me\workarea\tools\event\MyGraphicItemEventService::jclinit();
}

