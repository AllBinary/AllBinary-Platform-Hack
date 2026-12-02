// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class GameStatisticsFactory extends \org\allbinary\canvas\AndroidGameStatistics {
    public dynamic $stringBuffer = null;
    public static bool $jci_GameStatisticsFactory = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_GameStatisticsFactory) {
            return;
        }
        self::$jci_GameStatisticsFactory = true;
        self::$SINGLETON = (new \org\allbinary\canvas\GameStatisticsFactory())->jinit_GameStatisticsFactory_0();
    }

    public function initFields_GameStatisticsFactory(): this {
        $this->stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        return $this;
    }

    public function jinit_GameStatisticsFactory_0(): this {
        $this->jinit_AndroidGameStatistics_0();
        $this->initFields_GameStatisticsFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function add_1(dynamic $string): void {
        if (($this->stringBuffer->length_0() > 12000)) {
            $this->stringBuffer->delete_2(0, $this->stringBuffer->length_0());
            $this->stringBuffer->append_1('Old Stats Cleared');
        }
        $this->stringBuffer->append_1($string);
    }
    public function toString_0(): dynamic {
        return (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(parent::toString_0())->append_1($this->stringBuffer->toString_0())->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_GameStatisticsFactory(): void {
    \org\allbinary\canvas\GameStatisticsFactory::jclinit();
}

