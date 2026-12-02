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
        } catch (\Throwable $jxN68935) {
            $jcN68935 = \JR::caught($jxN68935);
            if (($jcN68935 is \java\lang\Exception)) {
                $e = $jcN68935;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN68935;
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
        } catch (\Throwable $jxN69228) {
            $jcN69228 = \JR::caught($jxN69228);
            if (($jcN69228 is \java\lang\Exception)) {
                $e = $jcN69228;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN69228;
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
        } catch (\Throwable $jxN69846) {
            $jcN69846 = \JR::caught($jxN69846);
            if (($jcN69846 is \java\lang\Exception)) {
                $e = $jcN69846;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN69846;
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
        } catch (\Throwable $jxN70327) {
            $jcN70327 = \JR::caught($jxN70327);
            if (($jcN70327 is \java\lang\Exception)) {
                $e = $jcN70327;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN70327;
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
        } catch (\Throwable $jxN70840) {
            $jcN70840 = \JR::caught($jxN70840);
            if (($jcN70840 is \java\lang\Exception)) {
                $e = $jcN70840;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN70840;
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
        } catch (\Throwable $jxN71458) {
            $jcN71458 = \JR::caught($jxN71458);
            if (($jcN71458 is \java\lang\Exception)) {
                $e = $jcN71458;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN71458;
            }
        }
        return null;
    }
    public function getDirectories_1(dynamic $path): dynamic {
        try {
            $visitorFileFilter = (new \org\allbinary\logic\io\file\filter\VisitorFileFilter())->jinit_VisitorFileFilter_1((new \org\allbinary\logic\io\file\directory\DirectoryBooleanFileVisitor())->jinit_DirectoryBooleanFileVisitor_0());
            $files = $this->subDirectory->search_2($visitorFileFilter, \org\allbinary\logic\io\file\AbFile::createAbFile_1($path));
            return $files;
        } catch (\Throwable $jxN71939) {
            $jcN71939 = \JR::caught($jxN71939);
            if (($jcN71939 is \java\lang\Exception)) {
                $e = $jcN71939;
            $e->printStackTrace_0();
            \java\lang\System::$out->println_1(((('Error: ' . \JR::str($e)) . "\nMsg: ") . \JR::s($e->getMessage_0())));
            } else {
                throw $jxN71939;
            }
        }
        return null;
    }
    public function getFiles_2(dynamic $a1, dynamic $a2): dynamic {
        if (\JR::isStr($a1) && \JR::isStr($a2)) {
            return $this->getFiles_2_String_String($a1, $a2);
        }
        if (\JR::isStr($a1) && \JR::isArr($a2)) {
            return $this->getFiles_2_String_StringA($a1, $a2);
        }
        return $this->getFiles_2_String_String($a1, $a2);
    }
    public function getTrackedFiles_2(dynamic $a1, dynamic $a2): dynamic {
        if (\JR::isStr($a1) && \JR::isStr($a2)) {
            return $this->getTrackedFiles_2_String_String($a1, $a2);
        }
        if (\JR::isStr($a1) && \JR::isArr($a2)) {
            return $this->getTrackedFiles_2_String_StringA($a1, $a2);
        }
        return $this->getTrackedFiles_2_String_String($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_FileListFetcher(): void {
    \org\allbinary\logic\io\file\FileListFetcher::jclinit();
}

