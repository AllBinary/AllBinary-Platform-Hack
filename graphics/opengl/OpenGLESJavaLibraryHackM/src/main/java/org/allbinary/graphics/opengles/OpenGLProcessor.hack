// Generated Code Do Not Modify
namespace org\allbinary\graphics\opengles;

class OpenGLProcessor extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public static bool $jci_OpenGLProcessor = false;

    public static function jclinit(): void {
        if (self::$jci_OpenGLProcessor) {
            return;
        }
        self::$jci_OpenGLProcessor = true;
    }

    public function initFields_OpenGLProcessor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        return $this;
    }

    public function jinit_OpenGLProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_OpenGLProcessor();
        return $this;
    }
    public function process_1(dynamic $gl): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_OpenGLProcessor(): void {
    \org\allbinary\graphics\opengles\OpenGLProcessor::jclinit();
}

