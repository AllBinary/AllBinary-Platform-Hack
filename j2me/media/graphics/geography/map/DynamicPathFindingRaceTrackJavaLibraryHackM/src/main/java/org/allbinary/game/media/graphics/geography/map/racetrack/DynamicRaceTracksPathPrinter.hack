// Generated Code Do Not Modify
namespace org\allbinary\game\media\graphics\geography\map\racetrack;

class DynamicRaceTracksPathPrinter extends \org\allbinary\media\graphics\geography\map\racetrack\RaceTracksPathPrinter {
    public dynamic $logUtil = null;
    public static bool $jci_DynamicRaceTracksPathPrinter = false;

    public static function jclinit(): void {
        if (self::$jci_DynamicRaceTracksPathPrinter) {
            return;
        }
        self::$jci_DynamicRaceTracksPathPrinter = true;
    }

    public function initFields_DynamicRaceTracksPathPrinter(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }

    public function jinit_DynamicRaceTracksPathPrinter_0(): this {
        $this->jinit_RaceTracksPathPrinter_0();
        $this->initFields_DynamicRaceTracksPathPrinter();
        return $this;
    }
    public function printAllPaths_3(dynamic $raceTrackGeographicMapInterfaceFactoryInterface, dynamic $pathFindingInfo, int $size): void {
        try {
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $geographicMapInterface = $raceTrackGeographicMapInterfaceFactoryInterface->getTrackInstance_1(\org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1($index));
                $list = \org\allbinary\media\graphics\geography\pathfinding\PathGenerator::getInstance_0()->createList_4($geographicMapInterface, \org\allbinary\media\graphics\geography\map\racetrack\RaceTrackRoadsGeographicMapCellHistoryFactory::getInstance_0(), $pathFindingInfo, 10);
                \java\lang\System::$out->println_1(('Track ' . ($index)));
                $this->printPaths_1($list);
            }
        } catch (\Throwable $jxN70580) {
            $jcN70580 = \JR::caught($jxN70580);
            if (($jcN70580 is \java\lang\Exception)) {
                $e = $jcN70580;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->PROCESS, $e);
            } else {
                throw $jxN70580;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_DynamicRaceTracksPathPrinter(): void {
    \org\allbinary\game\media\graphics\geography\map\racetrack\DynamicRaceTracksPathPrinter::jclinit();
}

