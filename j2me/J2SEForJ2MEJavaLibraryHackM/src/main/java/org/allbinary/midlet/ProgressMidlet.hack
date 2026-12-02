// Generated Code Do Not Modify
namespace org\allbinary\midlet;

class ProgressMidlet extends \org\allbinary\midlet\AllBinaryMidlet {
    public dynamic $abeClientInformation = null;
    public static bool $jci_ProgressMidlet = false;

    public static function jclinit(): void {
        if (self::$jci_ProgressMidlet) {
            return;
        }
        self::$jci_ProgressMidlet = true;
    }

    public function initFields_ProgressMidlet(): this {
        return $this;
    }
    public function jinit_ProgressMidlet_1(dynamic $clientInformationFactory): this {
        $this->jinit_AllBinaryMidlet_0();
        $this->initFields_ProgressMidlet();
        $this->preInit_0();
        $this->abeClientInformation = $clientInformationFactory->getInstance_0();
        return $this;
    }
    public function preInit_0(): void {
    }
    public function exitProgress_1(bool $isProgress): void {
        $processor = \org\allbinary\midlet\MidletExitProcessorFactory::getInstance_0()->getExitInstance_1($this);
        try {
            $primaryThreadPool = \org\allbinary\thread\PrimaryThreadPool::getInstance_0();
            $runnable = (new \org\allbinary\midlet\ExitRunnable())->jinit_ExitRunnable_3($this, $processor, $isProgress);
            $primaryThreadPool->runTask_1($runnable);
        } catch (\Throwable $jxN71899) {
            $jcN71899 = \JR::caught($jxN71899);
            if (($jcN71899 is \java\lang\Exception)) {
                $e = $jcN71899;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'exit', $e);
            try {
                $processor->process_0();
            } catch (\Throwable $jxN72114) {
                $jcN72114 = \JR::caught($jxN72114);
                if (($jcN72114 is \java\lang\Exception)) {
                    $e2 = $jcN72114;
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'exit', $e);
                } else {
                    throw $jxN72114;
                }
            }
            } else {
                throw $jxN71899;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_ProgressMidlet(): void {
    \org\allbinary\midlet\ProgressMidlet::jclinit();
}

