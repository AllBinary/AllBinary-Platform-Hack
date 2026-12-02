// Generated Code Do Not Modify
namespace org\allbinary\thread;

class BaseImageLoadingProcessor extends \java\lang\Object_ {
    public static bool $jci_BaseImageLoadingProcessor = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BaseImageLoadingProcessor) {
            return;
        }
        self::$jci_BaseImageLoadingProcessor = true;
        self::$instance = (new \org\allbinary\thread\BaseImageLoadingProcessor())->jinit_BaseImageLoadingProcessor_0();
    }

    public function initFields_BaseImageLoadingProcessor(): this {
        return $this;
    }

    public function jinit_BaseImageLoadingProcessor_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BaseImageLoadingProcessor();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function runTask_0(): void {
    }
}

<<__DynamicallyCallable>>
function jclinit_BaseImageLoadingProcessor(): void {
    \org\allbinary\thread\BaseImageLoadingProcessor::jclinit();
}

