// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class AllBinaryMediaManager extends \java\lang\Object_ {
    public static bool $jci_AllBinaryMediaManager = false;
    public static dynamic $THIS = 'AllBinaryMediaManagerNoMediaMIDP1';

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
    public static function createPlayerFromInputStream_2(dynamic $stream, dynamic $type): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonString = \org\allbinary\string\CommonStrings::getInstance_0();
        $logUtil->putF_3($commonString->START, self::$THIS, 'creatPlayer(InputStream)');
        return \org\allbinary\media\audio\NoPlayer::$NO_PLAYER;
    }
    public static function createPlayer_1(dynamic $locator): dynamic {
        $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $commonString = \org\allbinary\string\CommonStrings::getInstance_0();
        $logUtil->putF_3($commonString->START, self::$THIS, 'creatPlayer(locator)');
        return \org\allbinary\media\audio\NoPlayer::$NO_PLAYER;
    }
    public static function playTone_3(int $frequency, int $time, int $volume): void {
    }
    public static function getSupportedContentTypes_1(dynamic $protocol): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0();
    }
    public static function getSupportedProtocols_1(dynamic $content_type): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->getArrayInstance_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AllBinaryMediaManager(): void {
    \org\allbinary\media\audio\AllBinaryMediaManager::jclinit();
}

