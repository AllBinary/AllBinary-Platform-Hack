// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class AbFile extends \java\lang\Object_ implements \org\allbinary\logic\io\file\AbFileInterface {
    public dynamic $file = null;
    public static bool $jci_AbFile = false;
    public static dynamic $NULL_FILE = null;

    public static function jclinit(): void {
        if (self::$jci_AbFile) {
            return;
        }
        self::$jci_AbFile = true;
        self::$NULL_FILE = \org\allbinary\logic\io\file\AbFile::createAbFileFromRawPath_1(\org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING);
    }

    public function initFields_AbFile(): this {
        return $this;
    }
    public static function createAbFileWithChild_2(dynamic $file, dynamic $childPathName): dynamic {
        return (new \org\allbinary\logic\io\file\AbFile())->jinit_AbFile_1((new \java\io\File())->jinit_File_2($file->getFile_0(), $childPathName));
    }
    public static function createAbFile_1(dynamic $filePath): dynamic {
        return (new \org\allbinary\logic\io\file\AbFile())->jinit_AbFile_1((new \java\io\File())->jinit_File_1((new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($filePath, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING)->toFileSystemString_0()));
    }
    public static function createAbFilePathAndName_2(dynamic $filePath, dynamic $fileName): dynamic {
        return (new \org\allbinary\logic\io\file\AbFile())->jinit_AbFile_1((new \java\io\File())->jinit_File_2((new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($filePath, \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING)->toFileSystemString_0(), $fileName));
    }
    public static function createAbFileFromAbPath_1(dynamic $abPath): dynamic {
        return (new \org\allbinary\logic\io\file\AbFile())->jinit_AbFile_1((new \java\io\File())->jinit_File_1($abPath->toFileSystemString_0()));
    }
    public static function createAbFileFromRawPath_1(dynamic $filePath): dynamic {
        return (new \org\allbinary\logic\io\file\AbFile())->jinit_AbFile_1((new \java\io\File())->jinit_File_1($filePath));
    }
    public function jinit_AbFile_1(dynamic $file): this {
        $this->jinit_Object_0();
        $this->initFields_AbFile();
        $this->file = $file;
        return $this;
    }
    public function getFile_0(): dynamic {
        return $this->file;
    }
    public function getName_0(): dynamic {
        return $this->file->getName_0();
    }
    public function getParent_0(): dynamic {
        return $this->file->getParent_0();
    }
    public function getParentFile_0(): dynamic {
        return $this->file->getParentFile_0();
    }
    public function getPath_0(): dynamic {
        return $this->file->getPath_0();
    }
    public function isAbsolute_0(): bool {
        return $this->file->isAbsolute_0();
    }
    public function getAbsolutePath_0(): dynamic {
        return $this->file->getAbsolutePath_0();
    }
    public function getAbsoluteFile_0(): dynamic {
        return $this->file->getAbsoluteFile_0();
    }
    public function getCanonicalPath_0(): dynamic {
        return $this->file->getCanonicalPath_0();
    }
    public function getCanonicalFile_0(): dynamic {
        return $this->file->getCanonicalFile_0();
    }
    public function toURI_0(): dynamic {
        return $this->file->toURI_0();
    }
    public function canRead_0(): bool {
        return $this->file->canRead_0();
    }
    public function canWrite_0(): bool {
        return $this->file->canWrite_0();
    }
    public function exists_0(): bool {
        return $this->file->exists_0();
    }
    public function isDirectory_0(): bool {
        return $this->file->isDirectory_0();
    }
    public function isFile_0(): bool {
        return $this->file->isFile_0();
    }
    public function isHidden_0(): bool {
        return $this->file->isHidden_0();
    }
    public function lastModified_0(): int {
        return $this->file->lastModified_0();
    }
    public function length_0(): int {
        return $this->file->length_0();
    }
    public function createNewFile_0(): bool {
        return $this->file->createNewFile_0();
    }
    public function delete_0(): bool {
        return $this->file->delete_0();
    }
    public function deleteOnExit_0(): void {
        $this->file->deleteOnExit_0();
    }
    public function list_0(): dynamic {
        return $this->file->list_0();
    }
    public function listWithFilter_1(dynamic $filter): dynamic {
        return $this->file->list_1($filter);
    }
    public function listFiles_0(): dynamic {
        return $this->file->listFiles_0();
    }
    public function listFilesFileNameFilter_1(dynamic $filter): dynamic {
        return $this->file->listFiles_1($filter);
    }
    public function listFilesFileFilter_1(dynamic $filter): dynamic {
        return $this->file->listFiles_1($filter);
    }
    public function mkdir_0(): bool {
        return $this->file->mkdir_0();
    }
    public function mkdirs_0(): bool {
        return $this->file->mkdirs_0();
    }
    public function renameTo_1(dynamic $dest): bool {
        return $this->file->renameTo_1($dest->getFile_0());
    }
    public function setLastModified_1(int $time): bool {
        return $this->file->setLastModified_1($time);
    }
    public function setReadOnly_0(): bool {
        return $this->file->setReadOnly_0();
    }
    public function setWritable_2(bool $writable, bool $ownerOnly): bool {
        return $this->file->setExecutable_2($writable, $ownerOnly);
    }
    public function setWritable_1(bool $writable): bool {
        return $this->file->setWritable_1($writable);
    }
    public function setReadable_2(bool $readable, bool $ownerOnly): bool {
        return $this->file->setReadable_2($readable, $ownerOnly);
    }
    public function setReadable_1(bool $readable): bool {
        return $this->file->setReadable_1($readable);
    }
    public function setExecutable_2(bool $executable, bool $ownerOnly): bool {
        return $this->file->setExecutable_2($executable, $ownerOnly);
    }
    public function setExecutable_1(bool $executable): bool {
        return $this->file->setExecutable_1($executable);
    }
    public function canExecute_0(): bool {
        return $this->file->canExecute_0();
    }
    public function getTotalSpace_0(): int {
        return $this->file->getTotalSpace_0();
    }
    public function getFreeSpace_0(): int {
        return $this->file->getFreeSpace_0();
    }
    public function getUsableSpace_0(): int {
        return $this->file->getUsableSpace_0();
    }
    public function compareTo_1(dynamic $pathname): int {
        return $this->file->compareTo_1($pathname);
    }
    public function equals_1(dynamic $obj): bool {
        return \org\allbinary\TsUtil::getInstance_0()->equalsNotstring_2($this->file, $obj);
    }
    public function hashCode_0(): int {
        return $this->file->hashCode_0();
    }
    public function toString_0(): dynamic {
        return $this->file->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_AbFile(): void {
    \org\allbinary\logic\io\file\AbFile::jclinit();
}

