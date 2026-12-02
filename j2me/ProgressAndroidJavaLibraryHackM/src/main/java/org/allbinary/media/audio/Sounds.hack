// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class Sounds extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $soundStrings = null;
    public dynamic $soundsFactoryInterface = null;
    public static bool $jci_Sounds = false;

    public static function jclinit(): void {
        if (self::$jci_Sounds) {
            return;
        }
        self::$jci_Sounds = true;
    }

    public function initFields_Sounds(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->soundStrings = \org\allbinary\media\audio\SoundStrings::getInstance_0();
        return $this;
    }
    public function jinit_Sounds_1(dynamic $soundsFactoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_Sounds();
        $this->soundsFactoryInterface = $soundsFactoryInterface;
        return $this;
    }
    public function init_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->INIT);
        $commonLabels = \org\allbinary\string\CommonLabels::getInstance_0();
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $this->soundsFactoryInterface->init_0();
        $soundInterfaceArray = $this->soundsFactoryInterface->getSoundInterfaceArray_0();
        $smallIntegerSingletonFactory = \org\allbinary\logic\math\SmallIntegerSingletonFactory::getInstance_0();
        $indexInteger = \JR::nul();
        $indexString = \JR::nul();
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $i = 0;
        for (; ($i < \JR::alen($soundInterfaceArray)); $i = \JR::i32($i + 1)) {
            $soundInterfaceCanBeNull = $soundInterfaceArray->a[$i];
            if (($soundInterfaceCanBeNull !== null)) {
                $indexInteger = $smallIntegerSingletonFactory->getAt_1($i);
                $indexString = \JN::toString_0($indexInteger);
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $stringBuffer->append_1($commonLabels->INDEX_LABEL);
                $stringBuffer->append_1($indexString);
                $stringBuffer->append_1($this->soundStrings->SOUND);
                $stringBuffer->append_1(\JR::getClass($soundInterfaceCanBeNull)->getName_0());
                $this->logUtil->putF_3($stringBuffer->toString_0(), $this, $this->commonStrings->INIT);
                $soundInterfaceCanBeNull->init_0();
                $progressCanvas->addNormalPortion_2(100, (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1($this->soundStrings->INIT_SOUND)->append_1($indexString)->toString_0());
            }
        }
        $this->soundsFactoryInterface->setInitialized_1(true);
        $this->logUtil->putF_3($this->commonStrings->END, $this, $this->commonStrings->INIT);
    }
    public function stopAll_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->soundStrings->STOP_ALL);
        $soundInterfaceArray = $this->soundsFactoryInterface->getSoundInterfaceArray_0();
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $player = \JR::nul();
        $index = 0;
        for (; ($index < \JR::alen($soundInterfaceArray)); $index = \JR::i32($index + 1)) {
            if (($soundInterfaceArray->a[$index] !== null)) {
                $player = $soundInterfaceArray->a[$index]->getPlayerP_0();
                if (($player !== null)) {
                    $player->stop_0();
                    $progressCanvas->addPortion_3(100, $this->soundStrings->STOPPING_SOUND, $index);
                }
            }
        }
    }
    public function closeAll_0(): void {
        $this->logUtil->putF_3($this->commonStrings->START, $this, $this->soundStrings->CLOSE_ALL);
        $soundInterfaceArray = $this->soundsFactoryInterface->getSoundInterfaceArray_0();
        $progressCanvas = \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0();
        $player = \JR::nul();
        $index = 0;
        for (; ($index < \JR::alen($soundInterfaceArray)); $index = \JR::i32($index + 1)) {
            if (($soundInterfaceArray->a[$index] !== null)) {
                $player = $soundInterfaceArray->a[$index]->getPlayerP_0();
                if (($player !== null)) {
                    $player->close_0();
                    $progressCanvas->addPortion_3(100, $this->soundStrings->CLOSING_SOUND, $index);
                }
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_Sounds(): void {
    \org\allbinary\media\audio\Sounds::jclinit();
}

