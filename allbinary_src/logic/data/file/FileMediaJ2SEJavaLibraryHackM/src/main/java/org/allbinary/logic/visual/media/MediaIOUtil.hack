// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\media;

class MediaIOUtil extends \java\lang\Object_ {
    public static bool $jci_MediaIOUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MediaIOUtil) {
            return;
        }
        self::$jci_MediaIOUtil = true;
        self::$instance = (new \org\allbinary\logic\visual\media\MediaIOUtil())->jinit_MediaIOUtil_0();
    }

    public function initFields_MediaIOUtil(): this {
        return $this;
    }

    public function jinit_MediaIOUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MediaIOUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getReaderFormatNames_0(): dynamic {
        return \javax\imageio\ImageIO::getReaderFormatNames_0();
    }
    public function getWriterFormatNames_0(): dynamic {
        return \javax\imageio\ImageIO::getWriterFormatNames_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_MediaIOUtil(): void {
    \org\allbinary\logic\visual\media\MediaIOUtil::jclinit();
}

