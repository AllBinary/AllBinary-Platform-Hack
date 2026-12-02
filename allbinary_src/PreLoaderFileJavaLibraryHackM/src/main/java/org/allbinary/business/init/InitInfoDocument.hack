// Generated Code Do Not Modify
namespace org\allbinary\business\init;

class InitInfoDocument extends \java\lang\Object_ {
    public dynamic $initInfoDocument = null;
    public static bool $jci_InitInfoDocument = false;

    public static function jclinit(): void {
        if (self::$jci_InitInfoDocument) {
            return;
        }
        self::$jci_InitInfoDocument = true;
    }

    public function initFields_InitInfoDocument(): this {
        return $this;
    }
    public function jinit_InitInfoDocument_0(): this {
        $this->jinit_Object_0();
        $this->initFields_InitInfoDocument();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_InitInfoDocument(): void {
    \org\allbinary\business\init\InitInfoDocument::jclinit();
}

