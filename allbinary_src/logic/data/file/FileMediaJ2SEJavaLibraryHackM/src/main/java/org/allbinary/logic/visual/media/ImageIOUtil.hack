// Generated Code Do Not Modify
namespace org\allbinary\logic\visual\media;

class ImageIOUtil extends \java\lang\Object_ {
    public static bool $jci_ImageIOUtil = false;

    public static function jclinit(): void {
        if (self::$jci_ImageIOUtil) {
            return;
        }
        self::$jci_ImageIOUtil = true;
    }

    public function initFields_ImageIOUtil(): this {
        return $this;
    }

    public function jinit_ImageIOUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_ImageIOUtil();
        return $this;
    }
    public static function read_1(dynamic $file): dynamic {
        return \javax\imageio\ImageIO::read_1(\org\allbinary\logic\io\file\AbFileNativeUtil::get_1($file));
    }
    public static function write_3(dynamic $renderedImage, dynamic $name, dynamic $file): bool {
        return \javax\imageio\ImageIO::write_3($renderedImage, $name, \org\allbinary\logic\io\file\AbFileNativeUtil::get_1($file));
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageIOUtil(): void {
    \org\allbinary\logic\visual\media\ImageIOUtil::jclinit();
}

