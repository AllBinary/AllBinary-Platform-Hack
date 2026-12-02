// Generated Code Do Not Modify
namespace org\allbinary\game\displayable\canvas;

class NullDisplayable extends \javax\microedition\lcdui\Canvas {
    public dynamic $baseGameStatistics = null;
    public static bool $jci_NullDisplayable = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_NullDisplayable) {
            return;
        }
        self::$jci_NullDisplayable = true;
        self::$SINGLETON = (new \org\allbinary\game\displayable\canvas\NullDisplayable())->jinit_NullDisplayable_0();
    }

    public function initFields_NullDisplayable(): this {
        $this->baseGameStatistics = \org\allbinary\canvas\GameStatisticsFactory::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function jinit_NullDisplayable_0(): this {
        $this->jinit_Canvas_0();
        $this->initFields_NullDisplayable();
        return $this;
    }
    public function paint_1(dynamic $graphics): void {
        $this->baseGameStatistics->nextRefresh_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_NullDisplayable(): void {
    \org\allbinary\game\displayable\canvas\NullDisplayable::jclinit();
}

