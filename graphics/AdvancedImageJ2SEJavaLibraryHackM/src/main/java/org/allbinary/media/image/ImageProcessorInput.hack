// Generated Code Do Not Modify
namespace org\allbinary\media\image;

class ImageProcessorInput extends \java\lang\Object_ {
    public dynamic $bufferedImageArray = null;
    public dynamic $files = null;
    public static bool $jci_ImageProcessorInput = false;

    public static function jclinit(): void {
        if (self::$jci_ImageProcessorInput) {
            return;
        }
        self::$jci_ImageProcessorInput = true;
    }

    public function initFields_ImageProcessorInput(): this {
        return $this;
    }
    public function jinit_ImageProcessorInput_2(dynamic $files, dynamic $bufferedImageArray): this {
        $this->jinit_Object_0();
        $this->initFields_ImageProcessorInput();
        $this->bufferedImageArray = $bufferedImageArray;
        $this->files = $files;
        return $this;
    }
    public function getBufferedImageArray_0(): dynamic {
        return $this->bufferedImageArray;
    }
    public function getFiles_0(): dynamic {
        return $this->files;
    }
}

<<__DynamicallyCallable>>
function jclinit_ImageProcessorInput(): void {
    \org\allbinary\media\image\ImageProcessorInput::jclinit();
}

