// Generated Code Do Not Modify
namespace org\allbinary\game\input;

class KeyFactoryInitializer extends \org\allbinary\init\Init {
    public dynamic $logUtil = null;
    public static bool $jci_KeyFactoryInitializer = false;

    public static function jclinit(): void {
        if (self::$jci_KeyFactoryInitializer) {
            return;
        }
        self::$jci_KeyFactoryInitializer = true;
    }

    public function initFields_KeyFactoryInitializer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_KeyFactoryInitializer_0(): this {
        $this->jinit_Init_0();
        $this->initFields_KeyFactoryInitializer();
        return $this;
    }
    public function init_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->INIT);
        \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->initWithRange_2(0x2D0, 6);
    }
}

<<__DynamicallyCallable>>
function jclinit_KeyFactoryInitializer(): void {
    \org\allbinary\game\input\KeyFactoryInitializer::jclinit();
}

