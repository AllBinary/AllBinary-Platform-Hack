// Generated Code Do Not Modify
namespace org\allbinary\graphics\form\item;

class LimitCommandsVisitor extends \org\allbinary\logic\util\visitor\Visitor {
    public bool $isNotSmallDisplay = false;
    public static bool $jci_LimitCommandsVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_LimitCommandsVisitor) {
            return;
        }
        self::$jci_LimitCommandsVisitor = true;
    }

    public function initFields_LimitCommandsVisitor(): this {
        return $this;
    }
    public function jinit_LimitCommandsVisitor_0(): this {
        $this->jinit_Visitor_0();
        $this->initFields_LimitCommandsVisitor();
        $displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->isNotSmallDisplay = ((($displayInfo->isPortrait_0() && ($displayInfo->getLastHeight_0() > \org\allbinary\graphics\form\ScreenInfo::getInstance_0()->SMALL_WIDTH))) || (((!$displayInfo->isPortrait_0()) && ($displayInfo->getLastHeight_0() > \org\allbinary\graphics\form\ScreenInfo::getInstance_0()->SMALL_HEIGHT))));
        return $this;
    }
    public function visit_1(dynamic $anyType): dynamic {
        $command = $anyType;
        $booleanFactory = \org\allbinary\logic\java\bool\BooleanFactory::getInstance_0();
        if (((($this->isNotSmallDisplay || ($command->getPriority_0() == 1)) || (\JR::same($command, \org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->EXIT_COMMAND))) || (\JR::same($command, \org\allbinary\game\commands\GameCommandsFactory::getInstance_0()->EXIT_WITHOUT_PROGRESS_COMMAND)))) {
            return $booleanFactory->TRUE;
        } else {
            return $booleanFactory->FALSE;
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_LimitCommandsVisitor(): void {
    \org\allbinary\graphics\form\item\LimitCommandsVisitor::jclinit();
}

