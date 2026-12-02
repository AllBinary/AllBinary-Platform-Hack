// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\java\vm\stats;

class JvmStatisticsData extends \java\lang\Object_ {
    public static bool $jci_JvmStatisticsData = false;
    public static dynamic $JVM_STATISTICS = 'JVM_STATISTICS_';
    public static dynamic $NAME = null;
    public static dynamic $TOTAL_MEMORY_BYTES = null;
    public static dynamic $TOTAL_MEMORY_KILOBYTES = null;
    public static dynamic $TOTAL_MEMORY_MEGABYTES = null;
    public static dynamic $FREE_MEMORY_BYTES = null;
    public static dynamic $FREE_MEMORY_KILOBYTES = null;
    public static dynamic $FREE_MEMORY_MEGABYTES = null;
    public static dynamic $MAX_MEMORY_BYTES = null;
    public static dynamic $MAX_MEMORY_KILOBYTES = null;
    public static dynamic $MAX_MEMORY_MEGABYTES = null;
    public static dynamic $NUMBER_OF_THREADS = null;

    public static function jclinit(): void {
        if (self::$jci_JvmStatisticsData) {
            return;
        }
        self::$jci_JvmStatisticsData = true;
        self::$NAME = (\JR::s(self::$JVM_STATISTICS) . 'NAME');
        self::$TOTAL_MEMORY_BYTES = (\JR::s(self::$JVM_STATISTICS) . 'TOTAL_MEMORY_BYTES');
        self::$TOTAL_MEMORY_KILOBYTES = (\JR::s(self::$JVM_STATISTICS) . 'TOTAL_MEMORY_KILOBYTES');
        self::$TOTAL_MEMORY_MEGABYTES = (\JR::s(self::$JVM_STATISTICS) . 'TOTAL_MEMORY_MEGABYTES');
        self::$FREE_MEMORY_BYTES = (\JR::s(self::$JVM_STATISTICS) . 'FREE_MEMORY_BYTES');
        self::$FREE_MEMORY_KILOBYTES = (\JR::s(self::$JVM_STATISTICS) . 'FREE_MEMORY_KILOBYTES');
        self::$FREE_MEMORY_MEGABYTES = (\JR::s(self::$JVM_STATISTICS) . 'FREE_MEMORY_MEGABYTES');
        self::$MAX_MEMORY_BYTES = (\JR::s(self::$JVM_STATISTICS) . 'MAX_MEMORY_BYTES');
        self::$MAX_MEMORY_KILOBYTES = (\JR::s(self::$JVM_STATISTICS) . 'MAX_MEMORY_KILOBYTES');
        self::$MAX_MEMORY_MEGABYTES = (\JR::s(self::$JVM_STATISTICS) . 'MAX_MEMORY_MEGABYTES');
        self::$NUMBER_OF_THREADS = (\JR::s(self::$JVM_STATISTICS) . 'NUMBER_OF_THREADS');
    }

    public function initFields_JvmStatisticsData(): this {
        return $this;
    }
    public function jinit_JvmStatisticsData_0(): this {
        $this->jinit_Object_0();
        $this->initFields_JvmStatisticsData();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_JvmStatisticsData(): void {
    \org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::jclinit();
}

