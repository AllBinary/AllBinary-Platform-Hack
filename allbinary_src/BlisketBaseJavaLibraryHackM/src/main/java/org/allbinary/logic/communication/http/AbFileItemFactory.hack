// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http;

class AbFileItemFactory extends \org\apache\commons\fileupload\DefaultFileItemFactory {
    public static bool $jci_AbFileItemFactory = false;

    public static function jclinit(): void {
        if (self::$jci_AbFileItemFactory) {
            return;
        }
        self::$jci_AbFileItemFactory = true;
    }

    public function initFields_AbFileItemFactory(): this {
        return $this;
    }
    public function jinit_AbFileItemFactory_0(): this {
        $this->jinit_DefaultFileItemFactory_0();
        $this->initFields_AbFileItemFactory();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileItemFactory(): void {
    \org\allbinary\logic\communication\http\AbFileItemFactory::jclinit();
}

