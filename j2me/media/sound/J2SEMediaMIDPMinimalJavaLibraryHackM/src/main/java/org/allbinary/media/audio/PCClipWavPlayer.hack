// Generated Code Do Not Modify
namespace org\allbinary\media\audio;

class PCClipWavPlayer extends \org\allbinary\media\audio\BasicPlayer implements \javax\sound\sampled\LineListener {
    public dynamic $logUtil = null;
    public dynamic $audioInputStream = null;
    public dynamic $clip = null;
    public static bool $jci_PCClipWavPlayer = false;

    public static function jclinit(): void {
        if (self::$jci_PCClipWavPlayer) {
            return;
        }
        self::$jci_PCClipWavPlayer = true;
    }

    public function initFields_PCClipWavPlayer(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_PCClipWavPlayer_1(dynamic $inputStream): this {
        $this->jinit_BasicPlayer_0();
        $this->initFields_PCClipWavPlayer();
        $audioInputStream = (new \javax\sound\sampled\AudioInputStream())->jinit_AudioInputStream_3((new \java\io\ByteArrayInputStream())->jinit_ByteArrayInputStream_1(\org\allbinary\logic\NullUtil::getInstance_0()->NULL_BYTE_ARRAY), \org\allbinary\media\audio\NullAudioFormat::$NULL_AUDIO_FORMAT, 0);
        $clip = (new \org\allbinary\media\audio\NullClip())->jinit_NullClip_0();
        try {
            $audioInputStream = \javax\sound\sampled\AudioSystem::getAudioInputStream_1($inputStream);
            $clip = $this->create_1($audioInputStream);
            if (($clip === null)) {
                $this->logUtil->put_4('Clip was null', $this, $this->commonStrings->CONSTRUCTOR, (new \java\lang\Exception())->jinit_Exception_0());
                throw \JR::t((new \java\lang\RuntimeException())->jinit_RuntimeException_0());
            }
        } catch (\Throwable $jxN83175) {
            $jcN83175 = \JR::caught($jxN83175);
            if (($jcN83175 is \java\lang\Exception)) {
                $e = $jcN83175;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, $this->commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN83175;
            }
        }
        $this->audioInputStream = $audioInputStream;
        $this->clip = $clip;
        return $this;
    }
    public function close_0(): void {
        \org\allbinary\thread\MusicThreadPool::getInstance_0()->runTask_1((new \org\allbinary\media\audio\PCClipWavPlayer_PCClipWavPlayer_Anon_close_1())->jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1($this));
    }
    public function close2_0(): void {
        $this->clip->drain_0();
        $this->clip->flush_0();
        $this->clip->close_0();
    }
    public function getContentType_0(): dynamic {
        return \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
    }
    public function start_0(): void {
        \org\allbinary\thread\MusicThreadPool::getInstance_0()->runTask_1((new \org\allbinary\media\audio\PCClipWavPlayer_PCClipWavPlayer_Anon_start_1())->jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1($this));
    }
    public function start2_0(): void {
        $this->clip->setFramePosition_1(0);
        $this->clip->loop_1($this->getLoopCount_0());
        $this->clip->start_0();
        parent::start_0();
    }
    public function create_1(dynamic $audioInputStream): dynamic {
        $clip = \javax\sound\sampled\AudioSystem::getClip_0();
        $clip->addLineListener_1($this);
        $clip->open_1($audioInputStream);
        return $clip;
    }
    public function stop_0(): void {
        \org\allbinary\thread\MusicThreadPool::getInstance_0()->runTask_1((new \org\allbinary\media\audio\PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1())->jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1($this));
    }
    public function stop2_0(): void {
        $this->clip->stop_0();
        parent::stop_0();
    }
    public function getControl_1(dynamic $controlType): dynamic {
        return (new \org\allbinary\media\audio\NullControl())->jinit_NullControl_0();
    }
    public function getControls_0(): dynamic {
        return \JR::newArray(0, null);
    }
    public function setVolume_2(int $leftVolume, int $rightVolume): void {
        $this->setVolumeF_1(\JR::f32(\JR::ddiv((\JR::f32($leftVolume)), \JR::f32(100.0))));
    }
    public function getVolume_0(): num {
        $masterGainFloatControl = $this->clip->getControl_1(\javax\sound\sampled\FloatControl::$Type->MASTER_GAIN);
        return \JR::f32(\java\lang\Math::pow_2(\JR::f32(10.0), \JR::ddiv($masterGainFloatControl->getValue_0(), \JR::f32(20.0))));
    }
    public function setVolumeF_1(num $volume): void {
        if ((($volume < \JR::f32(0.0)) || ($volume > \JR::f32(1.0)))) {
            throw \JR::t((new \java\lang\IllegalArgumentException())->jinit_IllegalArgumentException_1(('Volume: ' . \JR::fstr($volume))));
        }
        $masterGainFloatControl = $this->clip->getControl_1(\javax\sound\sampled\FloatControl::$Type->MASTER_GAIN);
        $masterGainFloatControl->setValue_1(\JR::f32(\JR::f32(20.0) * \JR::f32(\java\lang\Math::log10_1($volume))));
    }
    public function getDuration_0(): int {
        return \JR::ldiv($this->clip->getMicrosecondLength_0(), 1000);
    }
    public function update_1(dynamic $event): void {
        if (\JV::equals_1($event->getType_0(), \javax\sound\sampled\LineEvent::$Type->STOP)) {
            $size = $this->listenersList->size_0();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $listener = $this->listenersList->get_1($size);
                $listener->playerUpdate_3($this, \javax\microedition\media\PlayerListener_jstatics::$END_OF_MEDIA, null);
            }
        }
    }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 extends \org\allbinary\thread\ARunnable {
    public dynamic $jouter = null;
    public static bool $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 = false;

    public static function jclinit(): void {
        if (self::$jci_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1) {
            return;
        }
        self::$jci_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1 = true;
    }

    public function initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1(): this {
        return $this;
    }
        public function jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1_1(dynamic $jouter): this {
            $this->jinit_ARunnable_0();
            $this->initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_close_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            try {
                $this->jouter->close2_0();
            } catch (\Throwable $jxN85730) {
                $jcN85730 = \JR::caught($jxN85730);
                if (($jcN85730 is \java\lang\Exception)) {
                    $e = $jcN85730;
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->PROCESS, $e);
                } else {
                    throw $jxN85730;
                }
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 extends \org\allbinary\thread\ARunnable {
    public dynamic $jouter = null;
    public static bool $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 = false;

    public static function jclinit(): void {
        if (self::$jci_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1) {
            return;
        }
        self::$jci_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1 = true;
    }

    public function initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1(): this {
        return $this;
    }
        public function jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1_1(dynamic $jouter): this {
            $this->jinit_ARunnable_0();
            $this->initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_start_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            try {
                $this->jouter->start2_0();
            } catch (\Throwable $jxN86004) {
                $jcN86004 = \JR::caught($jxN86004);
                if (($jcN86004 is \java\lang\Exception)) {
                    $e = $jcN86004;
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->PROCESS, $e);
                } else {
                    throw $jxN86004;
                }
            }
        }
}

class PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 extends \org\allbinary\thread\ARunnable {
    public dynamic $jouter = null;
    public static bool $jci_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 = false;

    public static function jclinit(): void {
        if (self::$jci_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1) {
            return;
        }
        self::$jci_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1 = true;
    }

    public function initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1(): this {
        return $this;
    }
        public function jinit_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1_1(dynamic $jouter): this {
            $this->jinit_ARunnable_0();
            $this->initFields_PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1();
            $this->jouter = $jouter;
            return $this;
        }
        public function run_0(): void {
            try {
                $this->jouter->stop2_0();
            } catch (\Throwable $jxN86278) {
                $jcN86278 = \JR::caught($jxN86278);
                if (($jcN86278 is \java\lang\Exception)) {
                    $e = $jcN86278;
                \org\allbinary\logic\communication\log\PreLogUtil::putOE_4($this->jouter->commonStrings->EXCEPTION, $this, $this->jouter->commonStrings->PROCESS, $e);
                } else {
                    throw $jxN86278;
                }
            }
        }
}

<<__DynamicallyCallable>>
function jclinit_PCClipWavPlayer(): void {
    \org\allbinary\media\audio\PCClipWavPlayer::jclinit();
    \org\allbinary\media\audio\PCClipWavPlayer_PCClipWavPlayer_Anon_close_1::jclinit();
    \org\allbinary\media\audio\PCClipWavPlayer_PCClipWavPlayer_Anon_start_1::jclinit();
    \org\allbinary\media\audio\PCClipWavPlayer_PCClipWavPlayer_Anon_stop_1::jclinit();
}

