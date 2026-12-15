// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file\directory;

class Directory extends \java\lang\Object_ {
    public static bool $jci_Directory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_Directory) {
            return;
        }
        self::$jci_Directory = true;
        self::$instance = (new \org\allbinary\logic\io\file\directory\Directory())->jinit_Directory_0();
    }

    public function initFields_Directory(): this {
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_Directory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_Directory();
        return $this;
    }
    public function create_1_AbPath(dynamic $directoryAbPath): bool {
        return $this->create_1($directoryAbPath->toFileSystemString_0());
    }
    public function remove_1_AbPath(dynamic $existingDirectoryAbPath): void {
        $this->remove_1($existingDirectoryAbPath->toFileSystemString_0());
    }
    public function create_1_String(dynamic $directory): bool {
        try {
            $directoryFile = \org\allbinary\logic\io\file\FileFactory::getInstance_0()->getInstance_1($directory);
            if ((!$directoryFile->isDirectory_0())) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Creating Directories: ' . \JR::s($directory)), $this, 'create');
                if ((!$directoryFile->mkdirs_0())) {
                    return false;
                }
            }
            return true;
        } catch (\Throwable $jxN68800) {
            $jcN68800 = \JR::caught($jxN68800);
            if (($jcN68800 is \java\lang\Exception)) {
                $e = $jcN68800;
            \org\allbinary\logic\communication\log\PreLogUtil::putOE_4(('Error Creating Directories: ' . \JR::s($directory)), $this, 'create', $e);
            return false;
            } else {
                throw $jxN68800;
            }
        }
    }
    public function remove_1_String(dynamic $existingDirectory): void {
        $existingDirectoryFile = \org\allbinary\logic\io\file\FileFactory::getInstance_0()->getInstance_1($existingDirectory);
        if ($existingDirectoryFile->isDirectory_0()) {
            if ((\JR::alen($existingDirectoryFile->list_0()) > 0)) {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1((('Did not remove category: ' . \JR::s($existingDirectory)) . ' because files exist')));
            } else if ($existingDirectoryFile->delete_0()) {
                \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Successfully Removed: ' . \JR::s($existingDirectory)), 'Directory', 'remove');
            }
        } else {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Category Directory Is Missing:' . \JR::s($existingDirectory))));
        }
    }
    public function search_2_FileFilter_AbFile(dynamic $fileFilter, dynamic $file): dynamic {
        return $this->search_3($fileFilter, $file, false);
    }
    public function search_3_FileFilter_AbFile_boolean(dynamic $fileFilter, dynamic $file, bool $isRecursiveSearch): dynamic {
        $fileList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $recursiveFileList = \JR::nul();
        if ($file->isDirectory_0()) {
            $fileArray = $file->listFilesFileFilter_1($fileFilter);
            if (($fileArray === null)) {
                return $fileList;
            }
            $files = \org\allbinary\logic\io\file\FileWrapperUtil::wrapFiles_1($fileArray);
            if (($files === null)) {
                return $fileList;
            }
            $size = \JR::alen($files);
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $fileList->add_1($files->a[$index]);
                if ($isRecursiveSearch) {
                    $recursiveFileList = $this->search_3($fileFilter, $files->a[$index], $isRecursiveSearch);
                    $fileList->addAllList_1($recursiveFileList);
                }
            }
        }
        return $fileList;
    }
    public function search_1(dynamic $file): dynamic {
        return $this->search_2($file, false);
    }
    public function search_2_AbFile_boolean(dynamic $file, bool $isRecursiveSearch): dynamic {
        $fileList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $recursiveFileList = \JR::nul();
        if ($file->isDirectory_0()) {
            $fileArray = $file->listFiles_0();
            if (($fileArray === null)) {
                return $fileList;
            }
            $files = \org\allbinary\logic\io\file\FileWrapperUtil::wrapFiles_1($fileArray);
            if (($files === null)) {
                return $fileList;
            }
            $index = 0;
            for (; ($index < \JR::alen($files)); $index = \JR::i32($index + 1)) {
                $fileList->add_1($files->a[$index]);
                if ($isRecursiveSearch) {
                    $recursiveFileList = $this->search_2($files->a[$index], $isRecursiveSearch);
                    $fileList->addAllList_1($recursiveFileList);
                }
            }
        }
        return $fileList;
    }
    public function search_2_String_AbFile(dynamic $searchValue, dynamic $file): dynamic {
        return $this->search_3($searchValue, $file, false);
    }
    public function search_3_String_AbFile_boolean(dynamic $searchValue, dynamic $file, bool $isRecursiveSearch): dynamic {
        $fileList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $recursiveFileList = \JR::nul();
        if ($file->isDirectory_0()) {
            $fileArray = $file->listFiles_0();
            if (($fileArray === null)) {
                return $fileList;
            }
            $files = \org\allbinary\logic\io\file\FileWrapperUtil::wrapFiles_1($fileArray);
            if (($files === null)) {
                return $fileList;
            }
            $index = 0;
            for (; ($index < \JR::alen($files)); $index = \JR::i32($index + 1)) {
                if ((\JS::indexOf_1($files->a[$index]->getPath_0(), $searchValue) >= 0)) {
                    $fileList->add_1($files->a[$index]);
                }
                if ($isRecursiveSearch) {
                    $recursiveFileList = $this->search_3($searchValue, $files->a[$index], $isRecursiveSearch);
                    $fileList->addAllList_1($recursiveFileList);
                }
            }
        }
        return $fileList;
    }
    public function search_2_int_AbFile(int $level, dynamic $file): dynamic {
        return $this->search_3($level, $file, false);
    }
    public function search_3_int_AbFile_boolean(int $level, dynamic $file, bool $isRecursiveSearch): dynamic {
        $fileList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $recursiveFileList = \JR::nul();
        if ($file->isDirectory_0()) {
            $fileArray = $file->listFiles_0();
            if (($fileArray === null)) {
                return $fileList;
            }
            $files = \org\allbinary\logic\io\file\FileWrapperUtil::wrapFiles_1($fileArray);
            if (($files === null)) {
                return $fileList;
            }
            $index = 0;
            for (; ($index < \JR::alen($files)); $index = \JR::i32($index + 1)) {
                $fileList->add_1($files->a[$index]);
                if (($level <= 0)) {
                    return $fileList;
                }
                $recursiveFileList = $this->search_3(\JR::i32($level - 1), $files->a[$index], $isRecursiveSearch);
                $fileList->addAllList_1($recursiveFileList);
            }
        }
        return $fileList;
    }
    public function create_1(dynamic $a1): bool {
        if ((\JR::isStr($a1) || $a1 === null)) {
            return $this->create_1_String($a1);
        }
        if ((\JR::isA($a1, 'AbPath') || $a1 === null)) {
            return $this->create_1_AbPath($a1);
        }
        return $this->create_1_String($a1);
    }
    public function remove_1(dynamic $a1): void {
        if ((\JR::isStr($a1) || $a1 === null)) {
            $this->remove_1_String($a1); return;
        }
        if ((\JR::isA($a1, 'AbPath') || $a1 === null)) {
            $this->remove_1_AbPath($a1); return;
        }
        $this->remove_1_String($a1); return;
    }
    public function search_2(mixed $a1, mixed $a2): dynamic {
        if (\JR::isInt($a1) && (\JR::isA($a2, 'AbFile') || $a2 === null)) {
            return $this->search_2_int_AbFile(\JR::asInt($a1), \JR::dyn($a2));
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isA($a2, 'AbFile') || $a2 === null)) {
            return $this->search_2_String_AbFile(\JR::dyn($a1), \JR::dyn($a2));
        }
        if ((\JR::isA($a1, 'AbFile') || $a1 === null) && \JR::isBool($a2)) {
            return $this->search_2_AbFile_boolean(\JR::dyn($a1), \JR::asBool($a2));
        }
        if ((\JR::isA($a1, 'FileFilter') || $a1 === null) && (\JR::isA($a2, 'AbFile') || $a2 === null)) {
            return $this->search_2_FileFilter_AbFile(\JR::dyn($a1), \JR::dyn($a2));
        }
        return $this->search_2_int_AbFile(\JR::asInt($a1), \JR::dyn($a2));
    }
    public function search_3(mixed $a1, dynamic $a2, bool $a3): dynamic {
        if (\JR::isInt($a1) && (\JR::isA($a2, 'AbFile') || $a2 === null) && \JR::isBool($a3)) {
            return $this->search_3_int_AbFile_boolean(\JR::asInt($a1), $a2, $a3);
        }
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isA($a2, 'AbFile') || $a2 === null) && \JR::isBool($a3)) {
            return $this->search_3_String_AbFile_boolean(\JR::dyn($a1), $a2, $a3);
        }
        if ((\JR::isA($a1, 'FileFilter') || $a1 === null) && (\JR::isA($a2, 'AbFile') || $a2 === null) && \JR::isBool($a3)) {
            return $this->search_3_FileFilter_AbFile_boolean(\JR::dyn($a1), $a2, $a3);
        }
        return $this->search_3_int_AbFile_boolean(\JR::asInt($a1), $a2, $a3);
    }
}

<<__DynamicallyCallable>>
function jclinit_Directory(): void {
    \org\allbinary\logic\io\file\directory\Directory::jclinit();
}

