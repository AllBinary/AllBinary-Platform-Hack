// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic;

class NumberStringHudFactory extends \java\lang\Object_ {
    public dynamic $NULL_NUMBER_STRING_HUD = null;
    public static bool $jci_NumberStringHudFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_NumberStringHudFactory) {
            return;
        }
        self::$jci_NumberStringHudFactory = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0();
    }

    public function initFields_NumberStringHudFactory(): this {
        $this->NULL_NUMBER_STRING_HUD = $this->createHud_0();
        return $this;
    }

    public function jinit_NumberStringHudFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_NumberStringHudFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()))) {
            self::$instance = (new \org\allbinary\game\ag\layer\hud\basic\NumberStringHudFactory())->jinit_NumberStringHudFactory_0();
        }
        return self::$instance;
    }
    public function createHud_0(): dynamic {
        try {
            return (new \org\allbinary\game\ag\layer\hud\basic\NumberStringHud())->jinit_NumberStringHud_6(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, 9, \org\allbinary\game\graphics\hud\BasicHudFactory::getInstance_0()->ABSOLUTE, 1, 0, \org\allbinary\graphics\color\BasicColorFactory::getInstance_0()->NULL_COLOR);
        } catch (\Throwable $jxN69436) {
            $jcN69436 = \JR::caught($jxN69436);
            if (($jcN69436 is \java\lang\Exception)) {
                $e = $jcN69436;
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->CONSTRUCTOR, $e);
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            } else {
                throw $jxN69436;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_NumberStringHudFactory(): void {
    \org\allbinary\game\ag\layer\hud\basic\NumberStringHudFactory::jclinit();
}

