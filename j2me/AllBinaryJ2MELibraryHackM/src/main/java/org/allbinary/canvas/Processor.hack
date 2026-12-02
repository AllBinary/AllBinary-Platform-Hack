// Generated Code Do Not Modify
namespace org\allbinary\canvas;

class Processor extends \java\lang\Object_ {
    public static bool $jci_Processor = false;
    public static dynamic $SINGLETON = null;

    public static function jclinit(): void {
        if (self::$jci_Processor) {
            return;
        }
        self::$jci_Processor = true;
        self::$SINGLETON = (new \org\allbinary\canvas\Processor())->jinit_Processor_0();
    }

    public function initFields_Processor(): this {
        return $this;
    }

    public function jinit_Processor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Processor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$SINGLETON;
    }
    public function process_0(): void {
    }
    public function processt_1(int $timeDelta): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_Processor(): void {
    \org\allbinary\canvas\Processor::jclinit();
}

