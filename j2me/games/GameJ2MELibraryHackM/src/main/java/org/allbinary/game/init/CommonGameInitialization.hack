// Generated Code Do Not Modify
namespace org\allbinary\game\init;

class CommonGameInitialization extends \org\allbinary\game\init\BaseGameInitialization {
    public dynamic $commonStrings = null;
    public static bool $jci_CommonGameInitialization = false;

    public static function jclinit(): void {
        if (self::$jci_CommonGameInitialization) {
            return;
        }
        self::$jci_CommonGameInitialization = true;
    }

    public function initFields_CommonGameInitialization(): this {
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }
    public function jinit_CommonGameInitialization_2(dynamic $resourceInitializationArray, int $portion): this {
        $this->jinit_BaseGameInitialization_2($resourceInitializationArray, $portion);
        $this->initFields_CommonGameInitialization();
        return $this;
    }
    public function init_3(dynamic $abeClientInformation, dynamic $commandListener, int $level): void {
        parent::init_3($abeClientInformation, $commandListener, $level);
        $resourceLoadingLevelFactory = \org\allbinary\game\resource\ResourceLoadingLevelFactory::getInstance_0();
        if (((!$this->isGameInitialized_0()) && ($level == $resourceLoadingLevelFactory->LOAD_ALL->getLevel_0()))) {
            $this->setGameInitialized_1(true);
            $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
            \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0()->init_0();
            $progressCanvas->addNormalPortion_2(50, 'Integers');
            \org\allbinary\graphics\PointFactory::getInstance_0()->init_0();
            $progressCanvas->addNormalPortion_2(50, 'Points');
            \org\allbinary\math\AngleFactory::getInstance_0();
            $progressCanvas->addNormalPortion_2(50, 'Angles');
            $this->initGame_0();
            $this->resourceInitializationArray->a[$this->GAME_RESOURCES]->init_0();
        }
        parent::resourceInitialization_1($level);
    }
    public function initGame_0(): void {
        throw \JR::t((new \java\lang\Exception())->jinit_Exception_1($this->commonStrings->NOT_IMPLEMENTED));
    }
}

<<__DynamicallyCallable>>
function jclinit_CommonGameInitialization(): void {
    \org\allbinary\game\init\CommonGameInitialization::jclinit();
}

