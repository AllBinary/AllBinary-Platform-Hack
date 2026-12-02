// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class SwtOpenGLESImageBridge extends \java\lang\Object_ {
    public static bool $jci_SwtOpenGLESImageBridge = false;

    public static function jclinit(): void {
        if (self::$jci_SwtOpenGLESImageBridge) {
            return;
        }
        self::$jci_SwtOpenGLESImageBridge = true;
    }

    public function initFields_SwtOpenGLESImageBridge(): this {
        return $this;
    }
    public function jinit_SwtOpenGLESImageBridge_0(): this {
        $this->jinit_Object_0();
        $this->initFields_SwtOpenGLESImageBridge();
        return $this;
    }
    public static function addImage_2(dynamic $util, dynamic $image): dynamic {
        return $util->addImage_1($image);
    }
    public static function isCustomScaling_2(dynamic $util, dynamic $image): bool {
        return $util->isCustomScaling_1($image);
    }
    public static function getOpenGLESImage_1(dynamic $image): dynamic {
        return $image;
    }
    public static function getBitmapImage_1(dynamic $image): dynamic {
        return $image->openGLBitmap->getImage_0();
    }
    public static function asImage_1(dynamic $image): dynamic {
        return $image;
    }
}

<<__DynamicallyCallable>>
function jclinit_SwtOpenGLESImageBridge(): void {
    \org\allbinary\media\image\SwtOpenGLESImageBridge::jclinit();
}

