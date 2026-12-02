// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\java\vm\stats;

class JvmStatisticsMapping extends \org\allbinary\logic\communication\java\vm\stats\JvmStatistics implements \org\allbinary\data\tables\TableMappingInterface {
    public static bool $jci_JvmStatisticsMapping = false;

    public static function jclinit(): void {
        if (self::$jci_JvmStatisticsMapping) {
            return;
        }
        self::$jci_JvmStatisticsMapping = true;
    }

    public function initFields_JvmStatisticsMapping(): this {
        return $this;
    }
    public function jinit_JvmStatisticsMapping_0(): this {
        $this->jinit_JvmStatistics_0();
        $this->initFields_JvmStatisticsMapping();
        return $this;
    }
    public function toHashMap_0(): dynamic {
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$FREE_MEMORY_BYTES, $this->getFreeMemoryBytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$FREE_MEMORY_KILOBYTES, $this->getFreeMemoryKilobytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$FREE_MEMORY_MEGABYTES, $this->getFreeMemoryMegabytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$MAX_MEMORY_BYTES, $this->getMaxMemoryBytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$MAX_MEMORY_KILOBYTES, $this->getMaxMemoryKilobytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$MAX_MEMORY_MEGABYTES, $this->getMaxMemoryMegabytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$NUMBER_OF_THREADS, $this->getNumberOfThreadsString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$TOTAL_MEMORY_BYTES, $this->getTotalMemoryBytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$TOTAL_MEMORY_KILOBYTES, $this->getTotalMemoryKilobytesString_0());
        $hashMap->put_2(\org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$TOTAL_MEMORY_MEGABYTES, $this->getTotalMemoryMegabytesString_0());
        return $hashMap;
    }
    public function getKey_0(): dynamic {
        return \org\allbinary\logic\communication\java\vm\stats\JvmStatisticsData::$NAME;
    }
    public function toVector_0(): dynamic {
        $vector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $vector->add_1($this->getFreeMemoryBytesString_0());
        $vector->add_1($this->getFreeMemoryKilobytesString_0());
        $vector->add_1($this->getFreeMemoryMegabytesString_0());
        $vector->add_1($this->getMaxMemoryBytesString_0());
        $vector->add_1($this->getMaxMemoryKilobytesString_0());
        $vector->add_1($this->getMaxMemoryMegabytesString_0());
        $vector->add_1($this->getNumberOfThreadsString_0());
        $vector->add_1($this->getTotalMemoryBytesString_0());
        $vector->add_1($this->getTotalMemoryKilobytesString_0());
        $vector->add_1($this->getTotalMemoryMegabytesString_0());
        return $vector;
    }
}

<<__DynamicallyCallable>>
function jclinit_JvmStatisticsMapping(): void {
    \org\allbinary\logic\communication\java\vm\stats\JvmStatisticsMapping::jclinit();
}

