// Generated Code Do Not Modify
namespace admin\taghelpers;

class CategoryRequestHelper extends \admin\taghelpers\ModifyTable {
    public dynamic $logUtil = null;
    public dynamic $pageContext = null;
    public dynamic $hashMap = null;
    public dynamic $request = null;
    public dynamic $categoryLoaderInterface = null;
    public dynamic $categoryInterface = null;
    public dynamic $childCategoryInterface = null;
    public dynamic $transformInfoInterface = null;
    public static bool $jci_CategoryRequestHelper = false;
    public static dynamic $categoryRequest = null;

    public static function jclinit(): void {
        if (self::$jci_CategoryRequestHelper) {
            return;
        }
        self::$jci_CategoryRequestHelper = true;
        self::$categoryRequest = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0()->append_1('<')->append_1(\org\allbinary\business\category\CategoryData::getInstance_0()->REQUEST)->append_1('>')->toString_0();
    }

    public function initFields_CategoryRequestHelper(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        return $this;
    }
    public function jinit_CategoryRequestHelper_2(dynamic $hashMap, dynamic $pageContext): this {
        $this->jinit_ModifyTable_0();
        $this->initFields_CategoryRequestHelper();
        try {
            $this->request = $pageContext->getRequest_0();
            $this->pageContext = $pageContext;
            $this->hashMap = $hashMap;
            $this->getXmlData_0();
        } catch (\Throwable $jxN73339) {
            $jcN73339 = \JR::caught($jxN73339);
            if (($jcN73339 is \java\lang\Exception)) {
                $e = $jcN73339;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'CategoryRequestHelper()', $e);
            }
            } else {
                throw $jxN73339;
            }
        }
        return $this;
    }
    public function getXmlData_0(): void {
        try {
            $map = $this->request->getParameterMap_0();
            $categoryData = \org\allbinary\business\category\CategoryData::getInstance_0();
            $keys = $map->keySet_0();
            $keyArray = $keys->toArray_0();
            $size = \JR::alen($keyArray);
            if (($size > 0)) {
                $xmlRequest = $keyArray->a[0];
                $index = 1;
                while ((($index < $size) && (!\JS::startsWith_1($xmlRequest, self::$categoryRequest)))) {
                    $xmlRequest = $keyArray->a[$index];
                    if (\JS::startsWith_1($xmlRequest, self::$categoryRequest)) {
                        break;
                    }
                }
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                    $this->logUtil->putF_3($xmlRequest, $this, 'getXmlData()');
                }
                $document = \org\allbinary\data\tree\dom\document\DomDocumentHelper::create_1($xmlRequest);
                $requestNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($categoryData->REQUEST, $document->getChildNodes_0());
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                    $this->logUtil->putF_3(\org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($document), $this, 'getXmlData()');
                }
                $this->setCategoryLoader_1($requestNode);
                $parentCategoryNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($categoryData->PARENT, $requestNode->getChildNodes_0());
                $categoryNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2($categoryData->NAME, $parentCategoryNode->getChildNodes_0());
                $this->categoryInterface = (new \org\allbinary\business\category\store\StoreCategoryFactory())->jinit_StoreCategoryFactory_1($this->transformInfoInterface)->getRootInstanceFromNode_1($categoryNode);
                $this->categoryInterface = $this->categoryLoaderInterface->get_1($this->categoryInterface);
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                    $this->categoryInterface->log_0();
                    $this->logUtil->putF_3('Loaded Parent Category', $this, 'getXmlData()');
                }
                $childCategoryNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNodeNoThrow_2($categoryData->NAME, $requestNode->getChildNodes_0());
                if (($childCategoryNode !== null)) {
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                        $this->logUtil->putF_3('Loading Child Category', $this, 'getXmlData()');
                    }
                    $this->childCategoryInterface = (new \org\allbinary\business\category\store\StoreCategoryFactory())->jinit_StoreCategoryFactory_1($this->transformInfoInterface)->getInstance_1($childCategoryNode);
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPER)) {
                        $this->childCategoryInterface->log_0();
                        $this->logUtil->putF_3('Loaded Child Category', $this, 'getXmlData()');
                    }
                } else {
                    $this->childCategoryInterface = $this->categoryInterface;
                }
            }
        } catch (\Throwable $jxN73805) {
            $jcN73805 = \JR::caught($jxN73805);
            if (($jcN73805 is \java\lang\Exception)) {
                $e = $jcN73805;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->TAGHELPERERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'getXmlData()', $e);
            }
            } else {
                throw $jxN73805;
            }
        }
    }
    public function setCategoryLoader_1(dynamic $requestNode): void {
        $storeNameNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\business\context\modules\storefront\StoreFrontData::getInstance_0()->NAME, $requestNode->getChildNodes_0());
        if (($storeNameNode !== null)) {
            $storeName = \org\allbinary\data\tree\dom\DomNodeHelper::getTextNodeValue_1($storeNameNode);
            if (($storeName !== null)) {
                $storeFrontInterface = \org\allbinary\business\context\modules\storefront\StoreFrontFactory::getInstance_1($storeName);
                $this->transformInfoInterface = (new \org\allbinary\logic\visual\transform\info\TransformInfoBasic())->jinit_TransformInfoBasic_3($storeFrontInterface, $this->hashMap, $this->pageContext);
                if (($this->transformInfoInterface === null)) {
                    throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('TransformInfo null'));
                }
                $storeCategoryFactory = (new \org\allbinary\business\category\store\StoreCategoryFactory())->jinit_StoreCategoryFactory_1($this->transformInfoInterface);
                $this->categoryLoaderInterface = \org\allbinary\data\tree\category\CategoryLoaderFactory::getInstance_1($storeCategoryFactory);
            } else {
                throw \JR::t((new \java\lang\Exception())->jinit_Exception_1(('Store Name Error: ' . \JR::s($storeName))));
            }
        }
    }
    public function insert_0(): dynamic {
        try {
            $success = 'Successfully Added the following to the Category table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('inserting', $this, 'insert()');
            }
            $this->categoryLoaderInterface->insert_2($this->categoryInterface, $this->childCategoryInterface);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'insert()');
            }
            return $success;
        } catch (\Throwable $jxN76339) {
            $jcN76339 = \JR::caught($jxN76339);
            if (($jcN76339 is \java\lang\Exception)) {
                $e = $jcN76339;
            $error = 'Failed to add item to Category';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'insert()', $e);
            }
            return $error;
            } else {
                throw $jxN76339;
            }
        }
    }
    public function delete_0(): dynamic {
        try {
            $success = ((('Successfully Removed ' . \JR::s(\org\allbinary\business\category\CategoryData::getInstance_0()->NAME)) . '=') . \JR::str($this->childCategoryInterface->getPath_0()));
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3('Deleting', $this, 'delete()');
            }
            $this->categoryLoaderInterface->delete_2($this->categoryInterface, $this->childCategoryInterface);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'delete()');
            }
            return $success;
        } catch (\Throwable $jxN76878) {
            $jcN76878 = \JR::caught($jxN76878);
            if (($jcN76878 is \java\lang\Exception)) {
                $e = $jcN76878;
            try {
                $error = ('Failed to remove category: ' . \JR::str($this->childCategoryInterface->getPath_0()));
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                    $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e);
                }
                return $error;
            } catch (\Throwable $jxN77253) {
                $jcN77253 = \JR::caught($jxN77253);
                if (($jcN77253 is \java\lang\Exception)) {
                    $e2 = $jcN77253;
                $error = 'Failed to remove category and show the path of the failed category';
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                    $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'delete()', $e2);
                }
                return $error;
                } else {
                    throw $jxN77253;
                }
            }
            } else {
                throw $jxN76878;
            }
        }
    }
    public function viewCategory_0(): dynamic {
        try {
            $document = (new \org\allbinary\business\category\CategoryComponent())->jinit_CategoryComponent_1($this->childCategoryInterface)->toXmlDoc_0();
            $xmlString = \org\allbinary\data\tree\dom\document\XmlDocumentHelper::toString_1($document);
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($xmlString, $this, 'viewCategory()');
            }
            return $xmlString;
        } catch (\Throwable $jxN77702) {
            $jcN77702 = \JR::caught($jxN77702);
            if (($jcN77702 is \java\lang\Exception)) {
                $e = $jcN77702;
            $error = 'Failed to get Category';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'viewCategory()', $e);
            }
            return $error;
            } else {
                throw $jxN77702;
            }
        }
    }
    public function viewCategories_0(): dynamic {
        try {
            $success = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'viewCategories()');
            }
            return $success;
        } catch (\Throwable $jxN78170) {
            $jcN78170 = \JR::caught($jxN78170);
            if (($jcN78170 is \java\lang\Exception)) {
                $e = $jcN78170;
            $error = 'Failed to view Categories table';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'viewCategories()', $e);
            }
            return $error;
            } else {
                throw $jxN78170;
            }
        }
    }
    public function update_0(): dynamic {
        try {
            $success = 'New Item Successfully added';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGS)) {
                $this->logUtil->putF_3($success, $this, 'update()');
            }
            return $success;
        } catch (\Throwable $jxN78578) {
            $jcN78578 = \JR::caught($jxN78578);
            if (($jcN78578 is \java\lang\Exception)) {
                $e = $jcN78578;
            $error = 'Failed to add Item';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->SQLTAGSERROR)) {
                $this->logUtil->put_4($this->commonStrings->EXCEPTION, $this, 'update()', $e);
            }
            return $error;
            } else {
                throw $jxN78578;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryRequestHelper(): void {
    \admin\taghelpers\CategoryRequestHelper::jclinit();
}

