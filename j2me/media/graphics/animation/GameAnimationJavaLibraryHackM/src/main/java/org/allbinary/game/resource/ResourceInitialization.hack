// Generated Code Do Not Modify
namespace org\allbinary\game\resource;

class ResourceInitialization extends \org\allbinary\init\Init {
    public static bool $jci_ResourceInitialization = false;

    public static function jclinit(): void {
        if (self::$jci_ResourceInitialization) {
            return;
        }
        self::$jci_ResourceInitialization = true;
    }

    public function initFields_ResourceInitialization(): this {
        return $this;
    }

    public function jinit_ResourceInitialization_0(): this {
        $this->jinit_Init_0();
        $this->initFields_ResourceInitialization();
        return $this;
    }
}

<<__DynamicallyCallable>>
function jclinit_ResourceInitialization(): void {
    \org\allbinary\game\resource\ResourceInitialization::jclinit();
}

