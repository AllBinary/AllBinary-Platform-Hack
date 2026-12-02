// Generated Code Do Not Modify
namespace org\allbinary\game\ag\ai\scroller;

class HorizontalScreenPatrolAI extends \org\allbinary\game\ai\BasicAI {
    public int $keyDirection = 0;
    public dynamic $displayInfoSingleton = null;
    public int $firingX = 0;
    public int $firedIndex = 0;
    public int $MAX_FIRE = 0;
    public dynamic $timeDelayHelper = null;
    public dynamic $secondaryPlayerQueue = null;
    public dynamic $sound = null;
    public static bool $jci_HorizontalScreenPatrolAI = false;
    public static dynamic $SOUND = null;

    public static function jclinit(): void {
        if (self::$jci_HorizontalScreenPatrolAI) {
            return;
        }
        self::$jci_HorizontalScreenPatrolAI = true;
        self::$SOUND = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->getAt_1(433);
    }

    public function initFields_HorizontalScreenPatrolAI(): this {
        $this->keyDirection = \javax\microedition\lcdui\Canvas::$LEFT;
        $this->displayInfoSingleton = \org\allbinary\graphics\displayable\DisplayInfoSingleton::getInstance_0();
        $this->firingX = $this->displayInfoSingleton->getLastHalfWidth_0();
        $this->firedIndex = 0;
        $this->MAX_FIRE = 28;
        $this->timeDelayHelper = (new \org\allbinary\time\TimeDelayHelper())->jinit_TimeDelayHelper_1(240);
        $this->secondaryPlayerQueue = \org\allbinary\media\audio\SecondaryPlayerQueueFactory::getInstance_0();
        return $this;
    }
    public function jinit_HorizontalScreenPatrolAI_3(dynamic $hashtable, dynamic $ownerLayerInterface, dynamic $gameInput): this {
        $this->jinit_BasicAI_2($ownerLayerInterface, $gameInput);
        $this->initFields_HorizontalScreenPatrolAI();
        $this->sound = $hashtable->get_1(self::$SOUND);
        if (($this->sound === null)) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No Sound Provided!!'));
        }
        return $this;
    }
    public function processAI_1(dynamic $allBinaryLayerManager): void {
        parent::processKeyAI_1($this->keyDirection);
        if ($this->timeDelayHelper->isTimeTNT_0()) {
            $layerInterface = $this->getOwnerLayerInterface_0();
            $currentOwnerLayerX = $layerInterface->getXP_0();
            if (($currentOwnerLayerX < \JR::i32(-$layerInterface->getWidth_0()))) {
                $y = \org\allbinary\game\rand\MyRandomFactory::getInstance_0()->getAbsoluteNextIntAllowZero_1(50);
                $layerInterface->setPosition_3(\JR::i32(\JR::i32($this->displayInfoSingleton->getLastWidth_0() + $layerInterface->getWidth_0()) + 50), $y, $layerInterface->getZP_0());
                $this->firedIndex = 0;
                $this->firingX = \JR::i32($this->displayInfoSingleton->getLastHalfWidth_0() + \org\allbinary\game\rand\MyRandomFactory::getInstance_0()->getNextInt_1($this->displayInfoSingleton->getLastHalfWidth_0()));
                $this->secondaryPlayerQueue->add_1($this->sound);
            }
            if ((($currentOwnerLayerX < $this->firingX) && ($currentOwnerLayerX > \JR::i32(-$layerInterface->getWidth_0())))) {
                parent::processKeyAI_1(\javax\microedition\lcdui\Canvas::$KEY_NUM1);
                $gameLayerManager = $allBinaryLayerManager;
                $FIRE = \JR::shr((\JR::i32($gameLayerManager->getGameInfo_0()->getCurrentLevel_0() + 12)), 2);
                if (($FIRE > $this->MAX_FIRE)) {
                    $FIRE = $this->MAX_FIRE;
                }
                if (($this->firedIndex > $FIRE)) {
                    $this->firedIndex = 0;
                    $this->firingX = \java\lang\Integer::$MIN_VALUE;
                }
                $this->firedIndex = \JR::i32($this->firedIndex + 1);
            }
        }
    }
    public function nextDirection_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_HorizontalScreenPatrolAI(): void {
    \org\allbinary\game\ag\ai\scroller\HorizontalScreenPatrolAI::jclinit();
}

