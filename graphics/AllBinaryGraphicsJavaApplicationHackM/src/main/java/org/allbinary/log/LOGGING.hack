// Generated Code Do Not Modify
namespace org\allbinary\log;

class LOGGING extends \java\lang\Object_ {
    public dynamic $name = null;
    public static bool $jci_LOGGING = false;
    public static dynamic $logging = null;
    public static dynamic $GRAPHICSPAINT = null;
    public static dynamic $GRAPHICSCREATION = null;
    public static dynamic $GRAPHICSDELETION = null;
    public static dynamic $LOADINGERROR = null;
    public static dynamic $MENUEVENT = null;
    public static dynamic $MOUSEEVENT = null;
    public static dynamic $KEYEVENT = null;
    public static dynamic $ACTIONEVENT = null;
    public static dynamic $ADJUSTMENTEVENT = null;
    public static dynamic $COMPONENTEVENT = null;
    public static dynamic $CONTAINEREVENT = null;
    public static dynamic $FOCUSEVENT = null;
    public static dynamic $HIERARCHYEVENT = null;
    public static dynamic $INPUTEVENT = null;
    public static dynamic $INVOCATIONEVENT = null;
    public static dynamic $ITEMEVENT = null;
    public static dynamic $PAINTEVENT = null;
    public static dynamic $TEXTEVENT = null;
    public static dynamic $WINDOWEVENT = null;

    public static function jclinit(): void {
        if (self::$jci_LOGGING) {
            return;
        }
        self::$jci_LOGGING = true;
        self::$logging = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        self::$GRAPHICSPAINT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Graphics Paint');
        self::$GRAPHICSCREATION = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Graphics Creation');
        self::$GRAPHICSDELETION = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Graphics Deletion');
        self::$LOADINGERROR = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Loading Error');
        self::$MENUEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Menu Action Event');
        self::$MOUSEEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Mouse Action Event');
        self::$KEYEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Keyboard Action Event');
        self::$ACTIONEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Action Event');
        self::$ADJUSTMENTEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Adjustment Action Event');
        self::$COMPONENTEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Component Action Event');
        self::$CONTAINEREVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Container Action Event');
        self::$FOCUSEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Focus Action Event');
        self::$HIERARCHYEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Hierarchy Action Event');
        self::$INPUTEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Input Action Event');
        self::$INVOCATIONEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Invocation Action Event');
        self::$ITEMEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Item Action Event');
        self::$PAINTEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Paint Action Event');
        self::$TEXTEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Text Action Event');
        self::$WINDOWEVENT = (new \org\allbinary\log\LOGGING())->jinit_LOGGING_1('Window Action Event');
    }

    public function initFields_LOGGING(): this {
        return $this;
    }
    public function jinit_LOGGING_1(dynamic $value): this {
        $this->jinit_Object_0();
        $this->initFields_LOGGING();
        $this->name = $value;
        self::$logging->add_1($value);
        return $this;
    }
    public static function contains_1(dynamic $logType): bool {
        return \JV::contains_1(self::$logging, $logType->toString_0());
    }
    public function toString_0(): dynamic {
        return $this->name;
    }
}

<<__DynamicallyCallable>>
function jclinit_LOGGING(): void {
    \org\allbinary\log\LOGGING::jclinit();
}

