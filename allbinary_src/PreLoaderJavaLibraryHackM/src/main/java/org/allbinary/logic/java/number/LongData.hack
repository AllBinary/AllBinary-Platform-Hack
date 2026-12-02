// Generated Code Do Not Modify
namespace org\allbinary\logic\java\number;

class LongData extends \java\lang\Object_ {
    public static bool $jci_LongData = false;
    public static int $MAX_LONG_LENGTH = 0;

    public static function jclinit(): void {
        if (self::$jci_LongData) {
            return;
        }
        self::$jci_LongData = true;
        self::$MAX_LONG_LENGTH = \JS::length_0(\JN::toString_0(\JR::box('Long', \java\lang\Long::$MAX_VALUE)));
    }

    public function initFields_LongData(): this {
        return $this;
    }
    public function jinit_LongData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_LongData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_LongData(): void {
    \org\allbinary\logic\java\number\LongData::jclinit();
}

