// Generated Code Do Not Modify
namespace org\allbinary\configuration;

class ApplicationConfiguration extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public bool $fullscreen = false;
    public bool $showTitleBar = false;
    public bool $progressBarView = false;
    public dynamic $FILE = null;
    public static bool $jci_ApplicationConfiguration = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ApplicationConfiguration) {
            return;
        }
        self::$jci_ApplicationConfiguration = true;
        self::$instance = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
    }

    public function initFields_ApplicationConfiguration(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->fullscreen = true;
        $this->showTitleBar = false;
        $this->progressBarView = false;
        $this->FILE = 'ReloadConfiguration.dat';
        return $this;
    }
    public static function getInstance_0(): dynamic {
        if ((\JR::same(self::$instance, \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT))) {
            self::$instance = (new \org\allbinary\configuration\ApplicationConfiguration())->jinit_ApplicationConfiguration_0();
        }
        return self::$instance;
    }
    public function jinit_ApplicationConfiguration_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ApplicationConfiguration();
        try {
            if (\org\allbinary\logic\io\file\FileFactory::getInstance_0()->isFile_1($this->FILE)) {
                $this->read_0();
            } else {
                $this->write_0();
            }
        } catch (\Throwable $jxN71959) {
            $jcN71959 = \JR::caught($jxN71959);
            if (($jcN71959 is \java\lang\Exception)) {
                $e = $jcN71959;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN71959;
            }
        }
        return $this;
    }
    public function read_0(): void {
        $fileInputStreamFactory = \org\allbinary\logic\io\FileStreamFactory::getInstance_0();
        $fileInputStream = $fileInputStreamFactory->getFileInputStreamInstance_2(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, $this->FILE);
        $dataInputStream = (new \org\allbinary\logic\io\AbDataInputStream())->jinit_AbDataInputStream_1($fileInputStream);
        $fullScreen = $dataInputStream->readInt_0();
        if (($fullScreen == 0)) {
            $this->setFullscreen_1(false);
        } else if (($fullScreen == 1)) {
            $this->setFullscreen_1(true);
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Invalid FullScreen ActivityConfiguration'));
        }
        $progressBarView = $dataInputStream->readInt_0();
        if (($progressBarView == 0)) {
            $this->setProgressBarView_1(false);
        } else if (($progressBarView == 1)) {
            $this->setProgressBarView_1(true);
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Invalid ProgressBarView ActivityConfiguration'));
        }
        $showTitleBar = $dataInputStream->readInt_0();
        if (($showTitleBar == 0)) {
            $this->setShowTitleBar_1(false);
        } else if (($showTitleBar == 1)) {
            $this->setShowTitleBar_1(true);
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Invalid ShowTitleBar ActivityConfiguration'));
        }
        $this->logUtil->putF_3(('Read Configuration: ' . \JR::s($this->toString_0())), $this, 'read');
    }
    public function write_0(): void {
        $closeable = \org\allbinary\logic\io\NullCloseable::$NULL_CLOSEABLE;
        try {
            $this->logUtil->putF_3(('Write Configuration: ' . \JR::s($this->toString_0())), $this, 'write');
            $fileInputStreamFactory = \org\allbinary\logic\io\FileStreamFactory::getInstance_0();
            $fileOutputStream = $fileInputStreamFactory->getFileOutputStreamInstance_2(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING, $this->FILE);
            $dataOutputStream = (new \org\allbinary\logic\io\AbDataOutputStream())->jinit_AbDataOutputStream_1($fileOutputStream);
            $closeable = $dataOutputStream;
            if ($this->isFullscreen_0()) {
                $dataOutputStream->writeInt_1(1);
            } else {
                $dataOutputStream->writeInt_1(0);
            }
            if ($this->isProgressBarView_0()) {
                $dataOutputStream->writeInt_1(1);
            } else {
                $dataOutputStream->writeInt_1(0);
            }
            if ($this->isShowTitleBar_0()) {
                $dataOutputStream->writeInt_1(1);
            } else {
                $dataOutputStream->writeInt_1(0);
            }
            $dataOutputStream->flush_0();
        } catch (\Throwable $jxN73082) {
            $jcN73082 = \JR::caught($jxN73082);
            if (($jcN73082 is \java\lang\Exception)) {
                $e = $jcN73082;
            throw \JR::t($e);
            } else {
                throw $jxN73082;
            }
        } finally {
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($closeable);
        }
    }
    public function update_1(dynamic $gameFeature): void {
        if ((\JR::same($gameFeature, \org\allbinary\game\configuration\feature\MainFeatureFactory::getInstance_0()->FULL_SCREEN))) {
            $features = \org\allbinary\game\configuration\feature\Features::getInstance_0();
            if ($features->isFeature_1($gameFeature)) {
                if ((!$this->isFullscreen_0())) {
                    $this->setFullscreen_1(true);
                    $this->write_0();
                }
            } else {
                if ($this->isFullscreen_0()) {
                    $this->setFullscreen_1(false);
                    $this->write_0();
                }
            }
        }
    }
    public function setFullscreen_1(bool $fullscreen): void {
        $this->fullscreen = $fullscreen;
    }
    public function isFullscreen_0(): bool {
        return $this->fullscreen;
    }
    public function setShowTitleBar_1(bool $showTitleBar): void {
        $this->showTitleBar = $showTitleBar;
    }
    public function isShowTitleBar_0(): bool {
        return $this->showTitleBar;
    }
    public function setProgressBarView_1(bool $progressBarView): void {
        $this->progressBarView = $progressBarView;
    }
    public function isProgressBarView_0(): bool {
        return $this->progressBarView;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1('isFullscreen: ');
        $stringBuffer->appendboolean_1($this->isFullscreen_0());
        $stringBuffer->append_1(' isProgressBarView: ');
        $stringBuffer->appendboolean_1($this->isProgressBarView_0());
        $stringBuffer->append_1(' isShowTitleBar: ');
        $stringBuffer->appendboolean_1($this->isShowTitleBar_0());
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_ApplicationConfiguration(): void {
    \org\allbinary\configuration\ApplicationConfiguration::jclinit();
}

