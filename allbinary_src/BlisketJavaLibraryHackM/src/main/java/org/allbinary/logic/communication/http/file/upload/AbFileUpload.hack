// Generated Code Do Not Modify
namespace org\allbinary\logic\communication\http\file\upload;

class AbFileUpload extends \org\apache\commons\fileupload\FileUpload {
    public static bool $jci_AbFileUpload = false;

    public static function jclinit(): void {
        if (self::$jci_AbFileUpload) {
            return;
        }
        self::$jci_AbFileUpload = true;
    }

    public function initFields_AbFileUpload(): this {
        return $this;
    }
    public function jinit_AbFileUpload_1(dynamic $fileItemFactory): this {
        $this->jinit_FileUpload_1($fileItemFactory);
        $this->initFields_AbFileUpload();
        return $this;
    }
    public function getItemIterator_1(dynamic $request): dynamic {
        return parent::getItemIterator_1((new \org\apache\commons\fileupload\servlet\ServletRequestContext())->jinit_ServletRequestContext_1($request));
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFileUpload(): void {
    \org\allbinary\logic\communication\http\file\upload\AbFileUpload::jclinit();
}

