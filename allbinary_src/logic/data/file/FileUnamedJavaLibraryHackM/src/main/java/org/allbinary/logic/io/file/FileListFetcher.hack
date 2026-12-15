// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FileListFetcher extends \java\lang\Object_ {
    public dynamic $subDirectory = null;
    public static bool $jci_FileListFetcher = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FileListFetcher) {
            return;
        }
        self::$jci_FileListFetcher = true;
        self::$instance = (new \org\allbinary\logic\io\file\FileListFetcher())->jinit_FileListFetcher_0();
    }

    public function initFields_FileListFetcher(): this {
        $this->subDirectory = \org\allbinary\logic\io\file\directory\SubDirectory::getInstance_0();
        return $this;
    }

    public function jinit_FileListFetcher_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileListFetcher();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getFiles_1(dynamic $path): dynamic {
        try {
            $files = $this->subDirectory->search_1(\org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN68967) {
            $jcN68967 = \JR::caught($jxN68967);
            if (($jcN68967 is \java\lang\Exception)) {
                $e = $jcN68967;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN68967;
            }
        }
        return null;
    }
    public function getFiles_2_String_StringA(dynamic $path, dynamic $includeExtensions): dynamic {
        try {
            $includeExtensionBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $size = \JR::alen($includeExtensions);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $includeExtensionBasicArrayList->add_1($includeExtensions->a[$index]);
            }
            $visitorFileFilter = (new \org\allbinary\logic\io\file\filter\VisitorFileFilter())->jinit_VisitorFileFilter_1((new \org\allbinary\logic\io\file\directory\DirectoryOrIncludeFileExtensionBooleanFileVisitor())->jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($includeExtensionBasicArrayList));
            $files = $this->subDirectory->search_2($visitorFileFilter, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN69260) {
            $jcN69260 = \JR::caught($jxN69260);
            if (($jcN69260 is \java\lang\Exception)) {
                $e = $jcN69260;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN69260;
            }
        }
        return null;
    }
    public function getFiles_2_String_String(dynamic $path, dynamic $includeExtension): dynamic {
        try {
            $includeExtensionBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $includeExtensionBasicArrayList->add_1($includeExtension);
            $visitorFileFilter = (new \org\allbinary\logic\io\file\filter\VisitorFileFilter())->jinit_VisitorFileFilter_1((new \org\allbinary\logic\io\file\directory\DirectoryOrIncludeFileExtensionBooleanFileVisitor())->jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($includeExtensionBasicArrayList));
            $files = $this->subDirectory->search_2($visitorFileFilter, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN69878) {
            $jcN69878 = \JR::caught($jxN69878);
            if (($jcN69878 is \java\lang\Exception)) {
                $e = $jcN69878;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN69878;
            }
        }
        return null;
    }
    public function getFiles_3(dynamic $path, dynamic $pathIncludes, dynamic $includeExtension): dynamic {
        try {
            $includeExtensionBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $includeExtensionBasicArrayList->add_1($includeExtension);
            $visitorFileFilter = (new \org\allbinary\logic\io\file\filter\VisitorFileFilter())->jinit_VisitorFileFilter_1((new \org\allbinary\logic\io\file\directory\DirectoryOrIncludeFileExtensionBooleanFileVisitor())->jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2($includeExtensionBasicArrayList, $pathIncludes));
            $files = $this->subDirectory->search_2($visitorFileFilter, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN70359) {
            $jcN70359 = \JR::caught($jxN70359);
            if (($jcN70359 is \java\lang\Exception)) {
                $e = $jcN70359;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN70359;
            }
        }
        return null;
    }
    public function getTrackedFiles_2_String_StringA(dynamic $path, dynamic $includeExtensions): dynamic {
        try {
            $includeExtensionBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $size = \JR::alen($includeExtensions);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $includeExtensionBasicArrayList->add_1($includeExtensions->a[$index]);
            }
            $visitorFileFilter = (new \org\allbinary\logic\io\file\filter\VisitorFileFilter())->jinit_VisitorFileFilter_1((new \org\allbinary\logic\io\file\directory\DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor())->jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($includeExtensionBasicArrayList));
            $files = $this->subDirectory->search_2($visitorFileFilter, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN70872) {
            $jcN70872 = \JR::caught($jxN70872);
            if (($jcN70872 is \java\lang\Exception)) {
                $e = $jcN70872;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN70872;
            }
        }
        return null;
    }
    public function getTrackedFiles_2_String_String(dynamic $path, dynamic $includeExtension): dynamic {
        try {
            $includeExtensionBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $includeExtensionBasicArrayList->add_1($includeExtension);
            $visitorFileFilter = (new \org\allbinary\logic\io\file\filter\VisitorFileFilter())->jinit_VisitorFileFilter_1((new \org\allbinary\logic\io\file\directory\DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor())->jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1($includeExtensionBasicArrayList));
            $files = $this->subDirectory->search_2($visitorFileFilter, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN71490) {
            $jcN71490 = \JR::caught($jxN71490);
            if (($jcN71490 is \java\lang\Exception)) {
                $e = $jcN71490;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN71490;
            }
        }
        return null;
    }
    public function getDirectories_1(dynamic $path): dynamic {
        try {
            $visitorFileFilter = (new \org\allbinary\logic\io\file\filter\VisitorFileFilter())->jinit_VisitorFileFilter_1((new \org\allbinary\logic\io\file\directory\DirectoryBooleanFileVisitor())->jinit_DirectoryBooleanFileVisitor_0());
            $files = $this->subDirectory->search_2($visitorFileFilter, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN71971) {
            $jcN71971 = \JR::caught($jxN71971);
            if (($jcN71971 is \java\lang\Exception)) {
                $e = $jcN71971;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN71971;
            }
        }
        return null;
    }
    public function getFiles_2(dynamic $a1, dynamic $a2): dynamic {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->getFiles_2_String_String($a1, $a2);
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isArr($a2) || $a2 === null)) {
            return $this->getFiles_2_String_StringA($a1, $a2);
        }
        return $this->getFiles_2_String_String($a1, $a2);
    }
    public function getTrackedFiles_2(dynamic $a1, dynamic $a2): dynamic {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->getTrackedFiles_2_String_String($a1, $a2);
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isArr($a2) || $a2 === null)) {
            return $this->getTrackedFiles_2_String_StringA($a1, $a2);
        }
        return $this->getTrackedFiles_2_String_String($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_FileListFetcher(): void {
    \org\allbinary\logic\io\file\FileListFetcher::jclinit();
}

