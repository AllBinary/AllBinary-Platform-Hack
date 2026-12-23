// Generated Code Do Not Modify
namespace org\allbinary\game\ag\layer\hud\basic;

class PlayerGameNotificationHud extends \org\allbinary\game\ag\layer\hud\basic\notification\GameNotificationHud implements \org\allbinary\graphics\font\UpdateMyFontInterface {
    public dynamic $gameTickTimeDelayHelper = null;
    public dynamic $EMPTY_STRING = null;
    public dynamic $displayInfo = null;
    public dynamic $timeDelayHelper = null;
    public dynamic $circularIndexUtil = null;
    public dynamic $gameNotification = null;
    public dynamic $permanentGameNotification = null;
    public dynamic $setAndRemoveProcessor = null;
    public dynamic $nextUnremoveableProcessor = null;
    public dynamic $processor = null;
    public dynamic $PERMANENT_GAME_NOTIFICATION = null;
    public dynamic $lastString = null;
    public dynamic $string = null;
    public dynamic $point = null;
    public int $width = 0;
    public static bool $jci_PlayerGameNotificationHud = false;

    public static function jclinit(): void {
        if (self::$jci_PlayerGameNotificationHud) {
            return;
        }
        self::$jci_PlayerGameNotificationHud = true;
    }

    public function initFields_PlayerGameNotificationHud(): this {
        $this->gameTickTimeDelayHelper = \org\allbinary\time\GameTickTimeDelayHelperFactory::getInstance_0();
        $this->EMPTY_STRING = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->displayInfo = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(0);
        $this->gameNotification = (new \org\allbinary\game\ag\layer\hud\basic\notification\GameNotification())->jinit_GameNotification_0();
        $this->permanentGameNotification = (new \org\allbinary\game\ag\layer\hud\basic\notification\GameNotification())->jinit_GameNotification_0();
        $this->setAndRemoveProcessor = (new \org\allbinary\game\ag\layer\hud\basic\SetAndRemoveProcessor())->jinit_SetAndRemoveProcessor_1($this);
        $this->nextUnremoveableProcessor = (new \org\allbinary\game\ag\layer\hud\basic\NextUnremoveableProcessor())->jinit_NextUnremoveableProcessor_1($this);
        $this->processor = \org\allbinary\canvas\Processor::getInstance_0();
        $this->PERMANENT_GAME_NOTIFICATION = 'Permanent Game Notification: ';
        $this->lastString = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->string = $this->EMPTY_STRING;
        $this->point = \org\allbinary\graphics\CustomGPoint::$NULL_CUSTOM_POINT;
        return $this;
    }
    public function jinit_PlayerGameNotificationHud_4(int $location, int $direction, int $bufferZone, dynamic $basicColor): this {
        $this->jinit_GameNotificationHud_4($location, $direction, $bufferZone, $basicColor);
        $this->initFields_PlayerGameNotificationHud();
        $this->circularIndexUtil = \org\allbinary\util\CircularIndexUtil::createInstance_1(0);
        $gameNotificationEventHandler = \org\allbinary\game\layer\hud\event\GameNotificationEventHandler::getInstance_0();
        $gameNotificationEventHandler->removeAllListeners_0();
        $gameNotificationEventHandler->addListenerInterface_1($this);
        return $this;
    }
    public function updateMeasurement_1(dynamic $graphics): void {
        try {
            parent::updateMeasurement_1($graphics);
            $font = $graphics->getFont_0();
            $this->width = $font->stringWidth_1($this->string);
            $this->processor->process_0();
            $this->processor = \org\allbinary\canvas\Processor::getInstance_0();
        } catch (\Throwable $jxN72049) {
            $jcN72049 = \JR::caught($jxN72049);
            if (($jcN72049 is \java\lang\Exception)) {
                $e = $jcN72049;
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->UPDATE, $e);
            } else {
                throw $jxN72049;
            }
        }
    }
    public function getPoint_2(int $x, int $y): dynamic {
        $this->point = \org\allbinary\graphics\CustomGPoint::getInstance3_2(0, 0);
        $this->point->setX_1($x);
        $this->point->setY_1($y);
        return $this->point;
    }
    public function add_4(dynamic $string, dynamic $seconds, dynamic $basicColor, dynamic $permanent): void {
        if (\JN::booleanValue_0($permanent)) {
            if (($this->lastString !== $string)) {
                $this->lastString = $string;
                $this->logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->PERMANENT_GAME_NOTIFICATION)->append_1($string)->toString_0(), $this, $this->commonStrings->ADD);
            }
            $this->permanentGameNotification->add_3($string, $seconds, $basicColor);
            $this->circularIndexUtil->setSize_1($this->permanentGameNotification->getSize_0());
        } else {
            $this->gameNotification->add_3($string, $seconds, $basicColor);
        }
    }
    public function processTick_0(): void {
        if ($this->timeDelayHelper->isTime_1($this->gameTickTimeDelayHelper->startTime)) {
            $gameAdState = \org\allbinary\business\advertisement\GameAdStateFactory::getInstance_0()->getCurrentInstance_0();
            if ($gameAdState->isShowingAtLocation_1($this->getLocation_0())) {
                $this->offsetY = -54;
            } else {
                $this->offsetY = 0;
            }
            if (($this->gameNotification->getSize_0() > 0)) {
                $this->setAndRemove_0();
            } else if (($this->permanentGameNotification->getSize_0() > 0)) {
                $this->setNextUnremoveable_0();
            } else {
                $this->string = $this->EMPTY_STRING;
            }
        }
    }
    public function setAndRemove_0(): void {
        $this->string = $this->gameNotification->stringList->removeAt_1(0);
        $this->processor = $this->setAndRemoveProcessor;
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function setAndRemoveProcess_0(): void {
        $this->setX_1(\JR::shr((\JR::i32($this->displayInfo->getLastWidth_0() - $this->width)), 1));
        $this->point->setX_1($this->getX_0());
        $this->point->setY_1($this->getY_0());
        $time = $this->gameNotification->timeList->removeAt_1(0);
        $iTime = \JR::i32(\JN::intValue_0($time) * 1000);
        if (($iTime == 0)) {
            $iTime = 500;
        }
        $this->timeDelayHelper->delay = $iTime;
        $this->setBasicColorP_1($this->gameNotification->colorList->removeAt_1(0));
    }
    public function setNextUnremoveable_0(): void {
        $index = $this->circularIndexUtil->getIndex_0();
        $this->string = $this->permanentGameNotification->stringList->objectArray->a[$index];
        $this->processor = $this->nextUnremoveableProcessor;
        $this->myFontProcessor = $this->updateMyFontProcessor;
    }
    public function setNextUnremoveableProcess_0(): void {
        $index = $this->circularIndexUtil->getIndex_0();
        $this->setX_1(\JR::shr((\JR::i32($this->displayInfo->getLastWidth_0() - $this->width)), 1));
        $this->point->setX_1($this->getX_0());
        $this->point->setY_1($this->getY_0());
        $time = $this->permanentGameNotification->timeList->objectArray->a[$index];
        $this->timeDelayHelper->delay = \JR::i32(\JN::intValue_0($time) * 1000);
        $this->setBasicColorP_1($this->permanentGameNotification->colorList->objectArray->a[$index]);
        $this->circularIndexUtil->next_0();
    }
    public function clear_0(): void {
        $this->gameNotification->clear_0();
        $this->permanentGameNotification->clear_0();
    }
    public function paint_1(dynamic $graphics): void {
        $this->myFontProcessor->process_1($graphics);
        parent::paintString_2($graphics, $this->string);
    }
}

<<__DynamicallyCallable>>
function jclinit_PlayerGameNotificationHud(): void {
    \org\allbinary\game\ag\layer\hud\basic\PlayerGameNotificationHud::jclinit();
}

