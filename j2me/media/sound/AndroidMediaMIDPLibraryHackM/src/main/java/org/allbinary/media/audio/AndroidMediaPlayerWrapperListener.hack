// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class AndroidMediaPlayerWrapperListener extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $androidMediaPlayerWrapper = null;
    public dynamic $mOnBufferingUpdateListener = null;
    public dynamic $mOnPreparedListener = null;
    public dynamic $mOnErrorListener = null;
    public dynamic $mOnCompletionListener = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->androidMediaPlayerWrapper = \org\allbinary\media\audio\AndroidMediaPlayerWrapper::$NULL_ANDROID_MEDIA_PLAYER_WRAPPER;
        $this->mOnBufferingUpdateListener = (new \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener())->jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1($this, $this);
        $this->mOnPreparedListener = (new \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener())->jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1($this, $this);
        $this->mOnErrorListener = (new \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener())->jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1($this, $this);
        $this->mOnCompletionListener = (new \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener())->jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1($this, $this);
        return $this;
    }
    public function jinit_AndroidMediaPlayerWrapperListener_1(dynamic $androidMediaPlayerWrapper): this {
        $this->jinit_Object_0();
        $this->initFields_AndroidMediaPlayerWrapperListener();
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
            $this->androidMediaPlayerWrapper = $androidMediaPlayerWrapper;
            $mediaPlayer = $androidMediaPlayerWrapper->getMediaPlayer_0();
            $mediaPlayer->setOnCompletionListener_1($this->mOnCompletionListener);
            $mediaPlayer->setOnBufferingUpdateListener_1($this->mOnBufferingUpdateListener);
            $mediaPlayer->setOnPreparedListener_1($this->mOnPreparedListener);
            $mediaPlayer->setOnErrorListener_1($this->mOnErrorListener);
        } catch (\Throwable $jxN71585) {
            $jcN71585 = \JR::caught($jxN71585);
            if (($jcN71585 is \java\lang\Exception)) {
                $e = $jcN71585;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN71585;
            }
        }
        return $this;
    }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener extends \java\lang\Object_ implements \android\media\MediaPlayer_OnBufferingUpdateListener {
    public dynamic $jouter = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener(): this {
        return $this;
    }

    public function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0(dynamic $jouter): this {
        $this->jouter = $jouter;
        $this->jinit_Object_0();
        $this->initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener();
        return $this;
    }
        public function onBufferingUpdate_2(dynamic $mediaPlayer, int $i): void {
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener extends \java\lang\Object_ implements \android\media\MediaPlayer_OnPreparedListener {
    public dynamic $jouter = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener(): this {
        return $this;
    }

    public function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0(dynamic $jouter): this {
        $this->jouter = $jouter;
        $this->jinit_Object_0();
        $this->initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener();
        return $this;
    }
        public function onPrepared_1(dynamic $mp): void {
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener extends \java\lang\Object_ implements \android\media\MediaPlayer_OnErrorListener {
    public dynamic $jouter = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener(): this {
        return $this;
    }

    public function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0(dynamic $jouter): this {
        $this->jouter = $jouter;
        $this->jinit_Object_0();
        $this->initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener();
        return $this;
    }
        public function onError_3(dynamic $mp, int $what, int $extra): bool {
            return false;
        }
}

class AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener extends \java\lang\Object_ implements \android\media\MediaPlayer_OnCompletionListener {
    public dynamic $jouter = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener(): this {
        return $this;
    }

    public function jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0(dynamic $jouter): this {
        $this->jouter = $jouter;
        $this->jinit_Object_0();
        $this->initFields_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener();
        return $this;
    }
        public function onCompletion_1(dynamic $mp): void {
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener extends \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener {
    public dynamic $jouter = null;
    public dynamic $ON_BUFFERING_UPDATE = null;
    public dynamic $androidMediaPlayerWrapperListener = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener(): this {
            $this->ON_BUFFERING_UPDATE = 'onBufferingUpdate()';
        return $this;
    }
        public function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_1(dynamic $jouter, dynamic $androidMediaPlayerWrapperListener): this {
            $this->jouter = $jouter;
            $this->jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_0($this->jouter);
            $this->initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener();
            $this->androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            return $this;
        }
        public function onBufferingUpdate_2(dynamic $mediaPlayer, int $i): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('Update buffer: ')->appendint_1($i)->append_1('%')->toString_0(), $this, $this->ON_BUFFERING_UPDATE);
            $this->androidMediaPlayerWrapperListener->androidMediaPlayerWrapper->update_1(\javax\microedition\media\PlayerListener_jstatics::$DEVICE_UNAVAILABLE);
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener extends \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener {
    public dynamic $jouter = null;
    public dynamic $ON_PREPARE = null;
    public dynamic $androidMediaPlayerWrapperListener = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener(): this {
            $this->ON_PREPARE = 'onPrepare()';
        return $this;
    }
        public function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_1(dynamic $jouter, dynamic $androidMediaPlayerWrapperListener): this {
            $this->jouter = $jouter;
            $this->jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_0($this->jouter);
            $this->initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener();
            $this->androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            return $this;
        }
        public function onPrepared_1(dynamic $mp): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->putF_3($commonStrings->START, $this, $this->ON_PREPARE);
            $this->androidMediaPlayerWrapperListener->androidMediaPlayerWrapper->update_1(\javax\microedition\media\PlayerListener_jstatics::$DEVICE_AVAILABLE);
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener extends \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener {
    public dynamic $jouter = null;
    public dynamic $ON_ERROR = null;
    public dynamic $androidMediaPlayerWrapperListener = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener(): this {
            $this->ON_ERROR = 'onError()';
        return $this;
    }
        public function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_1(dynamic $jouter, dynamic $androidMediaPlayerWrapperListener): this {
            $this->jouter = $jouter;
            $this->jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_0($this->jouter);
            $this->initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener();
            $this->androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            return $this;
        }
        public function onError_3(dynamic $mp, int $what, int $extra): bool {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $logUtil->putF_3((new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->START_LABEL)->append_1('What: ')->appendint_1($what)->append_1(' Extra: ')->appendint_1($extra)->toString_0(), $this, $this->ON_ERROR);
            $this->androidMediaPlayerWrapperListener->androidMediaPlayerWrapper->update_1(\javax\microedition\media\PlayerListener_jstatics::$ERROR);
            return true;
        }
}

class AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener extends \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener {
    public dynamic $jouter = null;
    public dynamic $ON_COMPLETE = null;
    public dynamic $androidMediaPlayerWrapperListener = null;
    public static bool $jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener = false;

    public static function jclinit(): void {
        if (self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener) {
            return;
        }
        self::$jci_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener = true;
    }

    public function initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener(): this {
            $this->ON_COMPLETE = 'onComplete()';
        return $this;
    }
        public function jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_1(dynamic $jouter, dynamic $androidMediaPlayerWrapperListener): this {
            $this->jouter = $jouter;
            $this->jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_0($this->jouter);
            $this->initFields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener();
            $this->androidMediaPlayerWrapperListener = $androidMediaPlayerWrapperListener;
            return $this;
        }
        public function onCompletion_1(dynamic $mp): void {
            $logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $logUtil->putF_3($commonStrings->START, $this, $this->ON_COMPLETE);
            $this->androidMediaPlayerWrapperListener->androidMediaPlayerWrapper->update_1(\javax\microedition\media\PlayerListener_jstatics::$END_OF_MEDIA);
        }
}

<<__DynamicallyCallable>>
function jclinit_AndroidMediaPlayerWrapperListener(): void {
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener::jclinit();
    \org\allbinary\media\audio\AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener::jclinit();
}

