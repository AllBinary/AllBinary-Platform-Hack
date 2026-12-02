// Generated Code Do Not Modify
namespace org\allbinary\graphics\displayable\screen;

class WebCommandProcessor extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $aboutCommandProcessor = null;
    public dynamic $list = null;
    public static bool $jci_WebCommandProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_WebCommandProcessor) {
            return;
        }
        self::$jci_WebCommandProcessor = true;
        self::$instance = (new \org\allbinary\graphics\displayable\screen\WebCommandProcessor())->jinit_WebCommandProcessor_0();
    }

    public function initFields_WebCommandProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->aboutCommandProcessor = \org\allbinary\graphics\displayable\screen\AboutCommandProcessor::getInstance_0();
        $this->list = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }

    public function jinit_WebCommandProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_WebCommandProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function process_3(dynamic $midletCommandListener, dynamic $command, dynamic $canvas): void {
        try {
            if ((\java\awt\Desktop::isDesktopSupported_0() && \java\awt\Desktop::getDesktop_0()->isSupported_1(\java\awt\Desktop::$Action->BROWSE))) {
                \java\awt\Desktop::getDesktop_0()->browse_1((new \java\net\URI())->jinit_URI_1($this->list->removeAt_1(0)));
            }
        } catch (\Throwable $jxN76369) {
            $jcN76369 = \JR::caught($jxN76369);
            if (($jcN76369 is \java\lang\Exception)) {
                $e = $jcN76369;
            $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
            $this->logUtil->put_4($commonStrings->EXCEPTION, $this, $commonStrings->PROCESS, $e);
            } else {
                throw $jxN76369;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_WebCommandProcessor(): void {
    \org\allbinary\graphics\displayable\screen\WebCommandProcessor::jclinit();
}

