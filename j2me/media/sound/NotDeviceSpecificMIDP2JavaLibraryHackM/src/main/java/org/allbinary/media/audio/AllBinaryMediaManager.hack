// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class AllBinaryMediaManager extends \java\lang\Object_ {
    public static bool $jci_AllBinaryMediaManager = false;
    public static dynamic $THIS = 'AllBinaryMediaManagerNoMIPD2';

    public static function jclinit(): void {
        if (self::$jci_AllBinaryMediaManager) {
            return;
        }
        self::$jci_AllBinaryMediaManager = true;
    }

    public function initFields_AllBinaryMediaManager(): this {
        return $this;
    }
    public function jinit_AllBinaryMediaManager_0(): this {
        $this->jinit_Object_0();
        $this->initFields_AllBinaryMediaManager();
        return $this;
    }
    public static function isMuted_0(): bool {
        return false;
    }
    public static function setMuted_1(bool $aMuted): void {
    }
    public static function update_0(): bool {
        return true;
    }
    public static function init_1(dynamic $soundsFactoryInterface): void {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonString = \org\allbinary\string\CommonStrings::getInstance_0();
        $logUtil->putF_3($commonString->START, self::$THIS, $commonString->INIT);
        \org\allbinary\graphics\canvas\transition\progress\ProgressCanvasFactory::getInstance_0()->addNormalPortion_2(50, 'Media Manager');
        (new \org\allbinary\media\audio\Sounds())->jinit_Sounds_1($soundsFactoryInterface)->init_0();
    }
    public static function shutdown_1(dynamic $soundsFactoryInterface): void {
        (new \org\allbinary\media\audio\Sounds())->jinit_Sounds_1($soundsFactoryInterface)->stopAll_0();
        (new \org\allbinary\media\audio\Sounds())->jinit_Sounds_1($soundsFactoryInterface)->closeAll_0();
        \org\allbinary\TsUtil::getInstance_0()->gc_0();
    }
    public static function createPlayer_1(dynamic $resource): dynamic {
        if (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0()->SOUND)) {
            if ((\org\allbinary\TsUtil::getInstance_0()->compareTo_2($resource, \javax\microedition\media\Manager::$TONE_DEVICE_LOCATOR) == 0)) {
                return \javax\microedition\media\Manager::createPlayer_1($resource);
            } else {
                $inputStream = \org\allbinary\data\resource\ResourceUtil::getInstance_0()->getResourceAsStream_1($resource);
                return \org\allbinary\MIDPUtil::getInstance_0()->createPlayerFromInputStream_2($inputStream, \org\allbinary\audio\AudioContentTypeDataFactory::getInstance_0()->MIME_AUDIO_WAV->getName_0());
            }
        } else {
            return \org\allbinary\media\audio\NoPlayer::$NO_PLAYER;
        }
    }
    public static function playTone_3(int $frequency, int $time, int $volume): void {
        if (\org\allbinary\game\configuration\feature\Features::getInstance_0()->isFeature_1(\org\allbinary\game\configuration\feature\GameFeatureFactory::getInstance_0()->SOUND)) {
            \javax\microedition\media\Manager::playTone_3($frequency, $time, $volume);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryMediaManager(): void {
    \org\allbinary\media\audio\AllBinaryMediaManager::jclinit();
}

