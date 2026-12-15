// Generated Code Do Not Modify
namespace org\allbinary\logic\io\file;

class FileLockUtil extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public static bool $jci_FileLockUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_FileLockUtil) {
            return;
        }
        self::$jci_FileLockUtil = true;
        self::$instance = (new \org\allbinary\logic\io\file\FileLockUtil())->jinit_FileLockUtil_0();
    }

    public function initFields_FileLockUtil(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function jinit_FileLockUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_FileLockUtil();
        return $this;
    }
    public function getAll_2(dynamic $vector, bool $isReturnOnFailure): dynamic {
        $fileLockVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $size = $vector->size_0();
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $file = $vector->get_1($index);
            $fileLock = $this->getLock_1($file);
            if (($fileLock !== null)) {
                $this->logUtil->putF_3(('File Lock Obtained: ' . \JR::s($file->getAbsolutePath_0())), $this, 'getAll');
                $fileLockVector->add_1($fileLock);
            } else if ($isReturnOnFailure) {
                $this->logUtil->putF_3(('Total Locks Obtained: ' . ($fileLockVector->size_0())), $this, 'getAll');
                return $fileLockVector;
            }
        }
        $this->logUtil->putF_3(('Total Locks Obtained: ' . ($fileLockVector->size_0())), $this, 'getAll');
        return $fileLockVector;
    }
    public function getAllPossible_1(dynamic $vector): dynamic {
        return $this->getAll_2($vector, false);
    }
    public function getAllOrNone_1(dynamic $vector): dynamic {
        $fileLockVector = $this->getAll_2($vector, true);
        if (($vector->size_0() != $fileLockVector->size_0())) {
            return (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        } else {
            return $fileLockVector;
        }
    }
    public function getLock_1_AbFile(dynamic $file): dynamic {
        try {
            return $this->getLock_1(\org\allbinary\logic\io\AbFileOutputStream::createFromAbFileAppend_2($file, true));
        } catch (\Throwable $jxN70398) {
            $jcN70398 = \JR::caught($jxN70398);
            if (($jcN70398 is \java\lang\Exception)) {
                $e = $jcN70398;
            $this->logUtil->put_4('Exception returns null', $this, 'getLock', $e);
            return null;
            } else {
                throw $jxN70398;
            }
        } finally {
        }
    }
    public function getLock_1_AbFileOutputStream(dynamic $fileOutputStream): dynamic {
        try {
            $fileLock = $this->getLock_1($fileOutputStream->getChannel_0());
            return $fileLock;
        } catch (\Throwable $jxN70606) {
            $jcN70606 = \JR::caught($jxN70606);
            if (($jcN70606 is \java\lang\Exception)) {
                $e = $jcN70606;
            $this->logUtil->put_4('Exception returns null', $this, 'getLock', $e);
            return null;
            } else {
                throw $jxN70606;
            }
        } finally {
            $this->logUtil->putF_3('Finally - Closing FileOutputStream', $this, 'getLock');
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($fileOutputStream);
        }
    }
    public function getLock_1_FileChannel(dynamic $fileChannel): dynamic {
        try {
            $fileLock = $fileChannel->tryLock_0();
            return $fileLock;
        } catch (\Throwable $jxN70914) {
            $jcN70914 = \JR::caught($jxN70914);
            if (($jcN70914 is \java\lang\Exception)) {
                $e = $jcN70914;
            $this->logUtil->put_4('Exception returns null', $this, 'getLock', $e);
            return null;
            } else {
                throw $jxN70914;
            }
        } finally {
            $this->logUtil->putF_3('Finally - Closing FileChannel', $this, 'getLock');
            $fileChannel->close_0();
        }
    }
    public function getLock_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'AbFile') || $a1 === null)) {
            return $this->getLock_1_AbFile($a1);
        }
        if ((\JR::isA($a1, 'AbFileOutputStream') || $a1 === null)) {
            return $this->getLock_1_AbFileOutputStream($a1);
        }
        if ((\JR::isA($a1, 'FileChannel') || $a1 === null)) {
            return $this->getLock_1_FileChannel($a1);
        }
        return $this->getLock_1_AbFile($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_FileLockUtil(): void {
    \org\allbinary\logic\io\file\FileLockUtil::jclinit();
}

