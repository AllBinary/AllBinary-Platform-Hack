// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class AndroidMediaPlayerWrapper extends \org\allbinary\media\audio\BasicPlayer {
    public dynamic $logUtil = null;
    public dynamic $mediaPlayer = null;
    public static bool $jci_AndroidMediaPlayerWrapper = false;
    public static dynamic $NULL_ANDROID_MEDIA_PLAYER_WRAPPER = null;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapper) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapper = true;
        self::$NULL_ANDROID_MEDIA_PLAYER_WRAPPER = \org\allbinary\media\audio\AndroidMediaPlayerWrapper::createPlayerWrapper_0();
    }

    public function initFields_AndroidMediaPlayerWrapper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->mediaPlayer = \org\allbinary\android\NullAndroidCanvas::$NULL_MEDIA_PLAYER;
        return $this;
    }
    public static function createPlayerWrapper_0(): dynamic {
        try {
            return (new \org\allbinary\media\audio\AndroidMediaPlayerWrapper())->jinit_AndroidMediaPlayerWrapper_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
        } catch (\Throwable $jxN73204) {
            $jcN73204 = \JR::caught($jxN73204);
            if (($jcN73204 is \java\lang\Exception)) {
                $e = $jcN73204;
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            } else {
                throw $jxN73204;
            }
        }
    }
    public function jinit_AndroidMediaPlayerWrapper_1(dynamic $resource): this {
        $this->jinit_BasicPlayer_0();
        $this->initFields_AndroidMediaPlayerWrapper();
        try {
            if ((\JR::same($resource, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING))) {
            } else {
                $resourceUtil = \org\allbinary\data\resource\ResourceUtil::getInstance_0();
                $mediaPlayer = \android\media\MediaPlayer::create_2($resourceUtil->getContext_0(), \JV::intValue_0($resourceUtil->getResourceId_1($resource)));
                if (($mediaPlayer === null)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Failed to create media player for: ')->append_1($resource)->append_1(' with id: ')->append_1(\JV::toString_0($resourceUtil->getResourceId_1($resource)))->toString_0()));
                }
                $this->setMediaPlayer_1($mediaPlayer);
                $this->mediaPlayer->setLooping_1(false);
            }
        } catch (\Throwable $jxN73494) {
            $jcN73494 = \JR::caught($jxN73494);
            if (($jcN73494 is \java\lang\Exception)) {
                $e = $jcN73494;
            $this->logUtil->put_4((\JR::s($this->commonStrings->EXCEPTION_LABEL) . \JR::s($resource)), $this, $this->commonStrings->CONSTRUCTOR, $e);
            throw \JR::t($e);
            } else {
                throw $jxN73494;
            }
        }
        return $this;
    }
    public function setLoopCount_1(int $count): void {
        parent::setLoopCount_1($count);
        if (((!\JR::same($this->mediaPlayer, \org\allbinary\android\NullAndroidCanvas::$NULL_MEDIA_PLAYER)) && ($this->mediaPlayer !== null))) {
            if (($count == 0)) {
                $this->mediaPlayer->setLooping_1(false);
            } else {
            }
        }
    }
    public function addPlayerListener_1(dynamic $playerListener): void {
        parent::addPlayerListener_1($playerListener);
    }
    public function removePlayerListener_1(dynamic $playerListener): void {
        parent::removePlayerListener_1($playerListener);
    }
    public function getState_0(): int {
        if ($this->mediaPlayer->isPlaying_0()) {
            return \javax\microedition\media\Player_jstatics::$STARTED;
        } else {
            return \javax\microedition\media\Player_jstatics::$PREFETCHED;
        }
    }
    public function close_0(): void {
        try {
            $this->mediaPlayer->release_0();
            $this->mediaPlayer = \org\allbinary\android\NullAndroidCanvas::$NULL_MEDIA_PLAYER;
        } catch (\Throwable $jxN74616) {
            $jcN74616 = \JR::caught($jxN74616);
            if (($jcN74616 is \java\lang\Exception)) {
                $e = $jcN74616;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CLOSE, $e);
            } else {
                throw $jxN74616;
            }
        }
    }
    public function start_0(): void {
        try {
            if ($this->mediaPlayer->isPlaying_0()) {
                $this->mediaPlayer->pause_0();
                $this->mediaPlayer->seekTo_1(0);
            }
            $this->mediaPlayer->start_0();
            parent::start_0();
        } catch (\Throwable $jxN74829) {
            $jcN74829 = \JR::caught($jxN74829);
            if (($jcN74829 is \java\lang\Exception)) {
                $e = $jcN74829;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->START_METHOD_NAME, $e);
            } else {
                throw $jxN74829;
            }
        }
    }
    public function stop_0(): void {
        try {
            $this->mediaPlayer->stop_0();
            $this->mediaPlayer->prepare_0();
            parent::stop_0();
        } catch (\Throwable $jxN75127) {
            $jcN75127 = \JR::caught($jxN75127);
            if (($jcN75127 is \java\lang\Exception)) {
                $e = $jcN75127;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'stop', $e);
            } else {
                throw $jxN75127;
            }
        }
    }
    public function update_1(dynamic $event): void {
        $this->logUtil->putF_3(('LineEvent: ' . \JR::s($event)), $this, $this->commonStrings->UPDATE);
        $size = $this->listenersList->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $listener = $this->listenersList->objectArray->a[$index];
            $listener->playerUpdate_3($this, $event, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT);
        }
    }
    public function setVolume_2(int $leftVolume, int $rightVolume): void {
        $this->mediaPlayer->setVolume_2(\JR::f32(\JR::ddiv((\JR::f32($leftVolume)), \JR::f32(100.0))), \JR::f32(\JR::ddiv((\JR::f32($rightVolume)), \JR::f32(100.0))));
    }
    public function getDuration_0(): int {
        return \JR::d2l($this->mediaPlayer->getDuration_0());
    }
    public function setMediaPlayer_1(dynamic $mediaPlayer): void {
        $this->mediaPlayer = $mediaPlayer;
    }
    public function getMediaPlayer_0(): dynamic {
        return $this->mediaPlayer;
    }
}

<<__DynamicallyCallable>>
function jclinit_AndroidMediaPlayerWrapper(): void {
    \org\allbinary\media\audio\AndroidMediaPlayerWrapper::jclinit();
}

