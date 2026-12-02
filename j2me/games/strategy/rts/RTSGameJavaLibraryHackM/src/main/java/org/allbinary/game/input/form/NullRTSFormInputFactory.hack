// Generated Code Do Not Modify
namespace org\allbinary\game\input\form;

class NullRTSFormInputFactory extends \java\lang\Object_ {
    public static bool $jci_NullRTSFormInputFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NullRTSFormInputFactory) {
            return;
        }
        self::$jci_NullRTSFormInputFactory = true;
        self::$SINGLETON = (new \org\allbinary\game\input\form\RTSFormInput())->jinit_RTSFormInput_1(\org\allbinary\game\identification\BasicGroupFactory::getInstance_0()->NONE_ARRAY);
    }

    public function initFields_NullRTSFormInputFactory(): this {
        return $this;
    }

    public function jinit_NullRTSFormInputFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NullRTSFormInputFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
}

<<__DynamicallyCallable>>
function jclinit_NullRTSFormInputFactory(): void {
    \org\allbinary\game\input\form\NullRTSFormInputFactory::jclinit();
}

