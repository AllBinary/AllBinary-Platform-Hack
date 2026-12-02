// Generated Code Do Not Modify
namespace org\allbinary\game\canvas;

class ABToGBUtil extends \java\lang\Object_ {
    public dynamic $abCanvas = null;
    public dynamic $allBinaryGameLayerManager = null;
    public static bool $jci_ABToGBUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_ABToGBUtil) {
            return;
        }
        self::$jci_ABToGBUtil = true;
        self::$instance = (new \org\allbinary\game\canvas\ABToGBUtil())->jinit_ABToGBUtil_0();
    }

    public function initFields_ABToGBUtil(): this {
        $this->abCanvas = \javax\microedition\lcdui\NullCanvas::$NULL_CANVAS;
        $this->allBinaryGameLayerManager = \org\allbinary\game\layer\AllBinaryGameLayerManager::getNullInstance_0();
        return $this;
    }

    public function jinit_ABToGBUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ABToGBUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
}

<<__DynamicallyCallable>>
function jclinit_ABToGBUtil(): void {
    \org\allbinary\game\canvas\ABToGBUtil::jclinit();
}

