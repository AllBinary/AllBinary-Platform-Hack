// Generated Code Do Not Modify
namespace org\allbinary;

class MIDPUtil extends \java\lang\Object_ {
    public static bool $jci_MIDPUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_MIDPUtil) {
            return;
        }
        self::$jci_MIDPUtil = true;
        self::$instance = (new \org\allbinary\MIDPUtil())->jinit_MIDPUtil_0();
    }

    public function initFields_MIDPUtil(): this {
        return $this;
    }

    public function jinit_MIDPUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_MIDPUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function createImageWH_2(int $width, int $height): dynamic {
        return \javax\microedition\lcdui\Image::createImageWH_2($width, $height);
    }
    public function createImageFromByteArray_3(dynamic $imageData, int $imageOffset, int $imageLength): dynamic {
        return \javax\microedition\lcdui\Image::createImageFromByteArray_3($imageData, $imageOffset, $imageLength);
    }
    public function createImageFromInputStream_1(dynamic $inputStream): dynamic {
        return \javax\microedition\lcdui\Image::createImageFromInputStream_1($inputStream);
    }
    public function createPlayerFromInputStream_2(dynamic $inputStream, dynamic $type): dynamic {
        return \javax\microedition\media\Manager::createPlayerFromInputStream_2($inputStream, $type);
    }
    public function appendItem_2(dynamic $form, dynamic $item): int {
        return $form->appendItem_1($item);
    }
}

<<__DynamicallyCallable>>
function jclinit_MIDPUtil(): void {
    \org\allbinary\MIDPUtil::jclinit();
}

