// Generated Code Do Not Modify
namespace org\allbinary\configuration;

class ApplicationConfiguration extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public bool $fullscreen = false;
    public bool $showTitleBar = false;
    public bool $progressBarView = false;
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
            $this->read_0();
        } catch (\Throwable $jxN68726) {
            $jcN68726 = \JR::caught($jxN68726);
            if (($jcN68726 is \java\lang\Exception)) {
                $e = $jcN68726;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->CONSTRUCTOR, $e);
            } else {
                throw $jxN68726;
            }
        }
        return $this;
    }
    public function read_0(): void {
        $this->setFullscreen_1(true);
        $this->setProgressBarView_1(false);
        $this->setShowTitleBar_1(false);
        $this->logUtil->putF_3(('Read Configuration: ' . \JR::s($this->toString_0())), $this, 'read');
    }
    public function write_0(): void {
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

