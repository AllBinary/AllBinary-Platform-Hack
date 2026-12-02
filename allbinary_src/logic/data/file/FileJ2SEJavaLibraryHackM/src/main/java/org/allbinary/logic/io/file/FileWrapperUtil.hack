// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FileWrapperUtil extends \java\lang\Object_ {
    public static bool $jci_FileWrapperUtil = false;

    public static function jclinit(): void {
        if (self::$jci_FileWrapperUtil) {
            return;
        }
        self::$jci_FileWrapperUtil = true;
    }

    public function initFields_FileWrapperUtil(): this {
        return $this;
    }

    public function jinit_FileWrapperUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileWrapperUtil();
        return $this;
    }
    public static function wrapFiles_1(dynamic $files): dynamic {
        try {
            $abFileArray = \JR::newArray(\JR::alen($files), null);
            $index = \JR::i32(\JR::alen($files) - 1);
            for (; ($index >= 0); $index = \JR::i32($index - 1)) {
                $abFileArray->a[$index] = (new \org\allbinary\logic\io\file\AbFile())->jinit_AbFile_1($files->a[$index]);
            }
            return $abFileArray;
        } catch (\Throwable $jxN67240) {
            $jcN67240 = \JR::caught($jxN67240);
            if (($jcN67240 is \java\lang\Exception)) {
                $e = $jcN67240;
            \org\allbinary\logic\communication\log\PreLogUtil::putSE_4('Exception Wrapping Files', 'FileWrapperUtil', 'wrapFiles', $e);
            return \JR::newArray(0, null);
            } else {
                throw $jxN67240;
            }
        }
    }
    public static function wrapFile_1(dynamic $file): dynamic {
        try {
            return (new \org\allbinary\logic\io\file\AbFile())->jinit_AbFile_1($file);
        } catch (\Throwable $jxN67674) {
            $jcN67674 = \JR::caught($jxN67674);
            if (($jcN67674 is \java\lang\Exception)) {
                $e = $jcN67674;
            \org\allbinary\logic\communication\log\PreLogUtil::putSE_4('Exception Wrapping File', 'FileWrapperUtil', 'wrapFile', $e);
            return \org\allbinary\logic\io\file\AbFile::$NULL_FILE;
            } else {
                throw $jxN67674;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_FileWrapperUtil(): void {
    \org\allbinary\logic\io\file\FileWrapperUtil::jclinit();
}

