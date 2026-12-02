// Generated Code Do Not Modify
namespace org\allbinary\input\motion\button;

class TouchScreenFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public bool $touch = false;
    public bool $multiTouch = false;
    public bool $multiTouchDistinct = false;
    public dynamic $touchScreenType = null;
    public static bool $jci_TouchScreenFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_TouchScreenFactory) {
            return;
        }
        self::$jci_TouchScreenFactory = true;
        self::$SINGLETON = (new \org\allbinary\input\motion\button\TouchScreenFactory())->jinit_TouchScreenFactory_0();
    }

    public function initFields_TouchScreenFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->touchScreenType = \org\allbinary\input\motion\button\TouchScreenTypesFactory::getInstance_0()->NOTOUCH;
        return $this;
    }
    public function jinit_TouchScreenFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_TouchScreenFactory();
        try {
            $this->setTouch_1(true);
            $this->setMultiTouch_1(false);
        } catch (\Throwable $jxN67755) {
            $jcN67755 = \JR::caught($jxN67755);
            if (($jcN67755 is \java\lang\Exception)) {
                $e = $jcN67755;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, self::$SINGLETON, $commonStrings->GET_INSTANCE, $e);
            } else {
                throw $jxN67755;
            }
        }
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function setMultiTouch_1(bool $multiTouch): void {
        $this->multiTouch = $multiTouch;
    }
    public function isMultiTouch_0(): bool {
        return $this->multiTouch;
    }
    public function setTouch_1(bool $touch): void {
        $this->touch = $touch;
    }
    public function isTouch_0(): bool {
        return $this->touch;
    }
    public function setMultiTouchDistinct_1(bool $multiTouchDistinct): void {
        $this->multiTouchDistinct = $multiTouchDistinct;
    }
    public function isMultiTouchDistinct_0(): bool {
        return $this->multiTouchDistinct;
    }
    public function setTouchScreenType_1(dynamic $touchScreenType): void {
        $this->touchScreenType = $touchScreenType;
    }
    public function getTouchScreenType_0(): dynamic {
        return $this->touchScreenType;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('TouchScreen: ');
        $stringBuffer->appendboolean_1($this->isTouch_0());
        $stringBuffer->append_1(' MultiTouch: ');
        $stringBuffer->appendboolean_1($this->isMultiTouch_0());
        $stringBuffer->append_1(' Distinct MultiTouch: ');
        $stringBuffer->appendboolean_1($this->isMultiTouchDistinct_0());
        $stringBuffer->append_1(' TouchScreenType: ');
        $stringBuffer->append_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->toString_1($this->getTouchScreenType_0()));
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_TouchScreenFactory(): void {
    \org\allbinary\input\motion\button\TouchScreenFactory::jclinit();
}

