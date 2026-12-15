// Generated Code Do Not Modify
namespace org\allbinary\business\backup;

class BlisketBackupFactory extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $stringUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $directory = null;
    public static bool $jci_BlisketBackupFactory = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_BlisketBackupFactory) {
            return;
        }
        self::$jci_BlisketBackupFactory = true;
        self::$instance = (new \org\allbinary\business\backup\BlisketBackupFactory())->jinit_BlisketBackupFactory_0();
    }

    public function initFields_BlisketBackupFactory(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->directory = \org\allbinary\logic\io\file\directory\Directory::getInstance_0();
        return $this;
    }

    public function jinit_BlisketBackupFactory_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BlisketBackupFactory();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function getFileBasicArrayList_1(dynamic $pathString): dynamic {
        $path = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($pathString, $this->stringUtil->EMPTY_STRING);
        $file = \org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1($path);
        return $this->directory->search_2($file, true);
    }
    public function backup_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'backup()');
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0());
            $stringBuffer->append_1(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->BACKUP_PATH);
            $backupPath = $stringBuffer->toString_0();
            $path = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($backupPath, $this->stringUtil->EMPTY_STRING);
            $fileBasicArrayList = $this->getFileBasicArrayList_1($backupPath);
            $this->backup_2($fileBasicArrayList, (\JR::s($path->toFileSystemString_0()) . 'backup.zip'));
        } catch (\Throwable $jxN74428) {
            $jcN74428 = \JR::caught($jxN74428);
            if (($jcN74428 is \java\lang\Exception)) {
                $e = $jcN74428;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            } else {
                throw $jxN74428;
            }
        }
    }
    public function backupViews_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'backupViews()');
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0());
            $stringBuffer->append_1(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->BACKUP_PATH);
            $backupPath = $stringBuffer->toString_0();
            $path = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($backupPath, $this->stringUtil->EMPTY_STRING);
            $fileBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $storeFrontsEntity = \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0();
            $storeFrontNamesBasicArrayList = $storeFrontsEntity->getStoreFrontNames_0();
            $size = $storeFrontNamesBasicArrayList->size_0();
            $nextStore = \JR::nul();
            $viewsPath = \JR::nul();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $nextStore = $storeFrontNamesBasicArrayList->get_1($index);
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0());
                $stringBuffer->append_1(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->VIEWS_PATH);
                $stringBuffer->append_1($nextStore);
                $viewsPath = $stringBuffer->toString_0();
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $stringBuffer->append_1('Backup Store Views: ');
                $stringBuffer->append_1($nextStore);
                $stringBuffer->append_1(' from: ');
                $stringBuffer->append_1($viewsPath);
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringBuffer->toString_0(), $this, 'backupViews()');
                $fileBasicArrayList->addAllList_1($this->getFileBasicArrayList_1($viewsPath));
            }
            $this->backup_2($fileBasicArrayList, (\JR::s($path->toFileSystemString_0()) . 'backupViews.zip'));
        } catch (\Throwable $jxN74945) {
            $jcN74945 = \JR::caught($jxN74945);
            if (($jcN74945 is \java\lang\Exception)) {
                $e = $jcN74945;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backupViews()', $e);
            } else {
                throw $jxN74945;
            }
        }
    }
    public function backupResources_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'backupResources()');
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0());
            $stringBuffer->append_1(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->BACKUP_PATH);
            $backupPath = $stringBuffer->toString_0();
            $path = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($backupPath, $this->stringUtil->EMPTY_STRING);
            $fileBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $storeFrontsEntity = \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0();
            $storeFrontNamesBasicArrayList = $storeFrontsEntity->getStoreFrontNames_0();
            $size = $storeFrontNamesBasicArrayList->size_0();
            $nextStore = \JR::nul();
            $storeFrontInterface = \JR::nul();
            $resourcesPath = \JR::nul();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $nextStore = $storeFrontNamesBasicArrayList->get_1($index);
                $storeFrontInterface = $storeFrontsEntity->getStoreFrontInterface_1($nextStore);
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0());
                $stringBuffer->append_1($storeFrontInterface->getCurrentHostNamePath_0());
                $stringBuffer->append_1($storeFrontInterface->getCategoryPath_0());
                $resourcesPath = $stringBuffer->toString_0();
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $stringBuffer->append_1('Backup Store Resrouces: ');
                $stringBuffer->append_1($nextStore);
                $stringBuffer->append_1(' from: ');
                $stringBuffer->append_1($resourcesPath);
                \org\allbinary\logic\communication\log\PreLogUtil::put_3($stringBuffer->toString_0(), $this, 'backupResources()');
                $fileBasicArrayList->addAllList_1($this->getFileBasicArrayList_1($resourcesPath));
            }
            $this->backup_2($fileBasicArrayList, (\JR::s($path->toFileSystemString_0()) . 'backupResources.zip'));
        } catch (\Throwable $jxN76269) {
            $jcN76269 = \JR::caught($jxN76269);
            if (($jcN76269 is \java\lang\Exception)) {
                $e = $jcN76269;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backupResources()', $e);
            } else {
                throw $jxN76269;
            }
        }
    }
    public function backupJsps_0(): void {
        try {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'backupJsps()');
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0());
            $stringBuffer->append_1(\org\allbinary\globals\PATH_GLOBALS::getInstance_0()->BACKUP_PATH);
            $backupPath = $stringBuffer->toString_0();
            $path = (new \org\allbinary\logic\io\path\AbPath())->jinit_AbPath_2($backupPath, $this->stringUtil->EMPTY_STRING);
            $fileBasicArrayList = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
            $storeFrontsEntity = \org\allbinary\data\tables\context\module\storefronts\StoreFrontsEntityFactory::getInstance_0()->getStoreFrontsEntityInstance_0();
            $storeFrontNamesBasicArrayList = $storeFrontsEntity->getStoreFrontNames_0();
            $size = $storeFrontNamesBasicArrayList->size_0();
            $nextStore = \JR::nul();
            $index = 0;
            for (; ($index < $size); $index = \JR::i32($index + 1)) {
                $nextStore = $storeFrontNamesBasicArrayList->get_1($index);
                \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Backup Store Jsps: ' . \JR::s($nextStore)), $this, 'backupJsps()');
                $stringBuffer->delete_2(0, $stringBuffer->length_0());
                $stringBuffer->append_1(\org\allbinary\globals\URLGLOBALS::getWebappPath_0());
                $stringBuffer->append_1($nextStore);
                $fileBasicArrayList->addAllList_1($this->getFileBasicArrayList_1($stringBuffer->toString_0()));
            }
            $this->backup_2($fileBasicArrayList, (\JR::s($path->toFileSystemString_0()) . 'backupJsps.zip'));
        } catch (\Throwable $jxN77664) {
            $jcN77664 = \JR::caught($jxN77664);
            if (($jcN77664 is \java\lang\Exception)) {
                $e = $jcN77664;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backupJsps()', $e);
            } else {
                throw $jxN77664;
            }
        }
    }
    public function backup_2(dynamic $fileBasicArrayList, dynamic $zipFile): void {
        try {
            $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
            $stringBuffer->delete_2(0, $stringBuffer->length_0());
            $stringBuffer->append_1('ZipFile: ');
            $stringBuffer->append_1($zipFile);
            $stringBuffer->append_1(' BasicArrayList: ');
            $stringBuffer->appendint_1($fileBasicArrayList->size_0());
            \org\allbinary\logic\communication\log\PreLogUtil::put_3(('Creating Backup Zip File: ' . \JR::s($stringBuffer->toString_0())), $this, 'backup()');
            \org\allbinary\logic\io\file\zip\ZipFileUtil::getInstance_0()->create_2($zipFile, $fileBasicArrayList);
            $this->logUtil->putF_3('Created Backup Zip File', $this, 'backup()');
        } catch (\Throwable $jxN78731) {
            $jcN78731 = \JR::caught($jxN78731);
            if (($jcN78731 is \java\lang\Exception)) {
                $e = $jcN78731;
            $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'backup()', $e);
            } else {
                throw $jxN78731;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_BlisketBackupFactory(): void {
    \org\allbinary\business\backup\BlisketBackupFactory::jclinit();
}

