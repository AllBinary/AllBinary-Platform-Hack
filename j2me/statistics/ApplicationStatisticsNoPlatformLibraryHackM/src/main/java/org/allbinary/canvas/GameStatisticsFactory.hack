// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class GameStatisticsFactory extends \org\allbinary\canvas\BaseGameStatistics {
    public static bool $jci_GameStatisticsFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_GameStatisticsFactory) {
            return;
        }
        self::$jci_GameStatisticsFactory = true;
        self::$instance = (new \org\allbinary\canvas\GameStatisticsFactory())->jinit_GameStatisticsFactory_0();
    }

    public function initFields_GameStatisticsFactory(): this {
        return $this;
    }

    public function jinit_GameStatisticsFactory_0(): this {
        $this->jinit_BaseGameStatistics_0();
        $this->initFields_GameStatisticsFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function add_1(dynamic $string): void {
    }
    public function toString_0(): dynamic {
        throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
    }
}

<<__DynamicallyCallable>>
function jclinit_GameStatisticsFactory(): void {
    \org\allbinary\canvas\GameStatisticsFactory::jclinit();
}

