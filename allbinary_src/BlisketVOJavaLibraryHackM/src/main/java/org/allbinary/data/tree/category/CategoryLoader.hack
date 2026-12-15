// Generated Code Do Not Modify
namespace org\allbinary\data\tree\category;

class CategoryLoader extends \org\allbinary\data\tree\category\CategoryModifierTree implements \org\allbinary\data\tree\category\CategoryLoaderInterface {
    public dynamic $logUtil = null;
    public static bool $jci_CategoryLoader = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryLoader) {
            return;
        }
        self::$jci_CategoryLoader = true;
    }

    public function initFields_CategoryLoader(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CategoryLoader_1(dynamic $categoryFactoryInterface): this {
        $this->jinit_CategoryModifierTree_1($categoryFactoryInterface);
        $this->initFields_CategoryLoader();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->CATEGORY)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)');
        }
        return $this;
    }
    public function getDoc_1(dynamic $categoryInterface): dynamic {
        try {
            if (($categoryInterface->getProperties_0()->getPath_1($categoryInterface->getHierarchy_0()) !== null)) {
                if (($categoryInterface->getHierarchy_0()->getLevel_0() == 1)) {
                    $rootAbFile = \org\allbinary\logic\io\file\AbFile::createAbFileFromAbPath_1($categoryInterface->getRootFilePath_0());
                    if ((!$rootAbFile->isDirectory_0())) {
                        $rootAbFile->mkdirs_0();
                        if ((!$rootAbFile->isDirectory_0())) {
                            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Could Not Create Directory'));
                        }
                        $this->save_1($categoryInterface);
                    }
                }
                $fileAbPath = $categoryInterface->getFilePath_0();
                $cryptFileReader = (new \org\allbinary\logic\control\crypt\file\CryptFileReader())->jinit_CryptFileReader_2(\org\allbinary\business\category\CategoryData::getInstance_0()->UNCRYPTED_EXTENSION, \org\allbinary\business\category\CategoryData::getInstance_0()->ENCRYPTED_EXTENSION);
                $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($cryptFileReader->get_1($fileAbPath));
                return $document;
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('Null Category'));
            }
        } catch (\Throwable $jxN73177) {
            $jcN73177 = \JR::caught($jxN73177);
            if (($jcN73177 is \java\lang\Exception)) {
                $e = $jcN73177;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                try {
                    $categoryInterface->log_0();
                } catch (\Throwable $jxN73809) {
                    $jcN73809 = \JR::caught($jxN73809);
                    if (($jcN73809 is \java\lang\Exception)) {
                        $e2 = $jcN73809;
                    $this->logUtil->put_4('Could Not Log Category', $this, 'getDoc', $e);
                    } else {
                        throw $jxN73809;
                    }
                }
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, 'getDoc', $e);
            }
            return null;
            } else {
                throw $jxN73177;
            }
        }
    }
    public function get_1_CategoryInterface(dynamic $categoryInterface): dynamic {
        try {
            $document = $this->getDoc_1($categoryInterface);
            $categoryNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME, $document->getChildNodes_0());
            return $this->addProperties_2($categoryInterface, $categoryNode->getChildNodes_0());
        } catch (\Throwable $jxN74067) {
            $jcN74067 = \JR::caught($jxN74067);
            if (($jcN74067 is \java\lang\Exception)) {
                $e = $jcN74067;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN74067;
            }
        }
    }
    public function get_1_Document(dynamic $document): dynamic {
        try {
            $categoryNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME, $document->getChildNodes_0());
            $loadedCategoryInterface = $this->categoryFactoryInterface->getRootInstanceFromNode_1($categoryNode);
            return $this->addProperties_2($loadedCategoryInterface, $categoryNode->getChildNodes_0());
        } catch (\Throwable $jxN74489) {
            $jcN74489 = \JR::caught($jxN74489);
            if (($jcN74489 is \java\lang\Exception)) {
                $e = $jcN74489;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN74489;
            }
        }
    }
    public function getAll_1_CategoryInterface(dynamic $categoryInterface): dynamic {
        try {
            $document = $this->getDoc_1($categoryInterface);
            return $this->getAll_1($document);
        } catch (\Throwable $jxN74919) {
            $jcN74919 = \JR::caught($jxN74919);
            if (($jcN74919 is \java\lang\Exception)) {
                $e = $jcN74919;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN74919;
            }
        }
    }
    public function getAll_1_Document(dynamic $document): dynamic {
        try {
            $categoryNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME, $document->getChildNodes_0());
            $loadedCategoryInterface = $this->categoryFactoryInterface->getRootInstanceFromNode_1($categoryNode);
            return $this->addProperties_2($loadedCategoryInterface, $categoryNode->getChildNodes_0());
        } catch (\Throwable $jxN75239) {
            $jcN75239 = \JR::caught($jxN75239);
            if (($jcN75239 is \java\lang\Exception)) {
                $e = $jcN75239;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN75239;
            }
        }
    }
    public function getAll_2(dynamic $parentCategoryInterface, dynamic $categoryNodeList): dynamic {
        try {
            if (($categoryNodeList !== null)) {
                $index = 0;
                for (; ($index < $categoryNodeList->getLength_0()); $index = \JR::i32($index + 1)) {
                    $categoryNode = $categoryNodeList->item_1($index);
                    if ((($categoryNode !== null) && (\JV::compareTo_1($categoryNode->getNodeName_0(), \org\allbinary\business\category\CategoryData::getInstance_0()->NAME) == 0))) {
                        $categoryInterface = $this->categoryFactoryInterface->getInstance_3($parentCategoryInterface->getHierarchy_0()->getRoot_0(), $parentCategoryInterface, $categoryNode);
                        $parentCategoryInterface->addChild_1($categoryInterface);
                    }
                }
            }
            return $parentCategoryInterface;
        } catch (\Throwable $jxN75669) {
            $jcN75669 = \JR::caught($jxN75669);
            if (($jcN75669 is \java\lang\Exception)) {
                $e = $jcN75669;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN75669;
            }
        }
    }
    public function addProperties_2(dynamic $loadedCategoryInterface, dynamic $categoryNodeList): dynamic {
        try {
            if (($categoryNodeList !== null)) {
                $index = 0;
                for (; ($index < $categoryNodeList->getLength_0()); $index = \JR::i32($index + 1)) {
                    $categoryNode = $categoryNodeList->item_1($index);
                    if ((($categoryNode !== null) && (\JV::compareTo_1($categoryNode->getNodeName_0(), \org\allbinary\business\category\CategoryData::getInstance_0()->NAME) == 0))) {
                        $categoryPropertiesInterface = (new \org\allbinary\business\category\properties\CategoryProperties())->jinit_CategoryProperties_1($categoryNode);
                        $loadedCategoryInterface->addChildProperty_1($categoryPropertiesInterface);
                    }
                }
            }
            return $loadedCategoryInterface;
        } catch (\Throwable $jxN76326) {
            $jcN76326 = \JR::caught($jxN76326);
            if (($jcN76326 is \java\lang\Exception)) {
                $e = $jcN76326;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLLOGGING)) {
                $this->logUtil->put_4($this->commonStrings->FAILURE, $this, $this->commonStrings->GET, $e);
            }
            return null;
            } else {
                throw $jxN76326;
            }
        }
    }
    public function get_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'CategoryInterface') || $a1 === null)) {
            return $this->get_1_CategoryInterface($a1);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->get_1_Document($a1);
        }
        return $this->get_1_CategoryInterface($a1);
    }
    public function getAll_1(dynamic $a1): dynamic {
        if ((\JR::isA($a1, 'CategoryInterface') || $a1 === null)) {
            return $this->getAll_1_CategoryInterface($a1);
        }
        if ((\JR::isA($a1, 'Document') || $a1 === null)) {
            return $this->getAll_1_Document($a1);
        }
        return $this->getAll_1_CategoryInterface($a1);
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryLoader(): void {
    \org\allbinary\data\tree\category\CategoryLoader::jclinit();
}

