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
        } catch (\Throwable $jxN73368) {
            $jcN73368 = \JR::caught($jxN73368);
            if (($jcN73368 is \java\lang\Exception)) {
                $e = $jcN73368;
            throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            } else {
                throw $jxN73368;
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
        } catch (\Throwable $jxN73658) {
            $jcN73658 = \JR::caught($jxN73658);
            if (($jcN73658 is \java\lang\Exception)) {
                $e = $jcN73658;
            $this->logUtil->put_4((\JR::s($this->commonStrings->EXCEPTION_LABEL) . \JR::s($resource)), $this, $this->commonStrings->CONSTRUCTOR, $e);
            throw \JR::t($e);
            } else {
                throw $jxN73658;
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
        } catch (\Throwable $jxN74780) {
            $jcN74780 = \JR::caught($jxN74780);
            if (($jcN74780 is \java\lang\Exception)) {
                $e = $jcN74780;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CLOSE, $e);
            } else {
                throw $jxN74780;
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
        } catch (\Throwable $jxN74993) {
            $jcN74993 = \JR::caught($jxN74993);
            if (($jcN74993 is \java\lang\Exception)) {
                $e = $jcN74993;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->START_METHOD_NAME, $e);
            } else {
                throw $jxN74993;
            }
        }
    }
    public function stop_0(): void {
        try {
            $this->mediaPlayer->stop_0();
            $this->mediaPlayer->prepare_0();
            parent::stop_0();
        } catch (\Throwable $jxN75291) {
            $jcN75291 = \JR::caught($jxN75291);
            if (($jcN75291 is \java\lang\Exception)) {
                $e = $jcN75291;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'stop', $e);
            } else {
                throw $jxN75291;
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

