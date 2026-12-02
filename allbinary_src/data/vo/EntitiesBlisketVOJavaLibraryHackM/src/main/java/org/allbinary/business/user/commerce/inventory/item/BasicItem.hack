// Generated Code Do Not Modify
namespace org\allbinary\business\user\commerce\inventory\item;

class BasicItem extends \java\lang\Object_ implements \org\allbinary\business\user\commerce\inventory\item\ItemInterface {
    public dynamic $logUtil = null;
    public dynamic $commonStrings = null;
    public dynamic $basicItemData = null;
    public dynamic $itemId = null;
    public dynamic $number = null;
    public dynamic $inBaskets = null;
    public dynamic $weight = null;
    public dynamic $enabled = null;
    public dynamic $newOrUsed = null;
    public dynamic $summary = null;
    public dynamic $distributor = null;
    public dynamic $idUsedByDistributor = null;
    public dynamic $producedBy = null;
    public dynamic $productionDate = null;
    public dynamic $startProductionDate = null;
    public dynamic $description = null;
    public dynamic $keywords = null;
    public dynamic $category = null;
    public dynamic $type = null;
    public dynamic $smallImage = null;
    public dynamic $mediumImage = null;
    public dynamic $largeImage = null;
    public dynamic $price = null;
    public dynamic $comment = null;
    public dynamic $customs = null;
    public dynamic $downloads = null;
    public dynamic $groups = null;
    public dynamic $options = null;
    public dynamic $permissions = null;
    public dynamic $specials = null;
    public bool $downloadable = false;
    public dynamic $timeEntered = null;
    public dynamic $lastModified = null;
    public static bool $jci_BasicItem = false;

    public static function jclinit(): void {
        if (self::$jci_BasicItem) {
            return;
        }
        self::$jci_BasicItem = true;
    }

    public function initFields_BasicItem(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $this->basicItemData = \org\allbinary\business\user\commerce\inventory\item\BasicItemData::getInstance_0();
        return $this;
    }
    public function jinit_BasicItem_1(dynamic $itemHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_BasicItem();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'Constructor(HashMap)');
        }
        $this->itemId = $itemHashMap->get_1($this->basicItemData->ID);
        $this->number = $itemHashMap->get_1($this->basicItemData->NUMBER);
        $this->inBaskets = $itemHashMap->get_1($this->basicItemData->INBASKETS);
        $this->weight = $itemHashMap->get_1($this->basicItemData->WEIGHT);
        $this->enabled = $itemHashMap->get_1(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE);
        $this->newOrUsed = $itemHashMap->get_1($this->basicItemData->NEWORUSED);
        $this->summary = $itemHashMap->get_1($this->basicItemData->SUMMARY);
        $this->distributor = $itemHashMap->get_1($this->basicItemData->DISTRIBUTOR);
        $this->idUsedByDistributor = $itemHashMap->get_1($this->basicItemData->IDUSEDBYDISTRIBUTOR);
        $this->producedBy = $itemHashMap->get_1($this->basicItemData->PRODUCEDBY);
        $this->productionDate = $itemHashMap->get_1($this->basicItemData->PRODUCTIONDATE);
        $this->startProductionDate = $itemHashMap->get_1($this->basicItemData->STARTPRODUCTIONDATE);
        $this->description = $itemHashMap->get_1($this->basicItemData->DESCRIPTION);
        $this->keywords = $itemHashMap->get_1($this->basicItemData->KEYWORDS);
        $this->category = $itemHashMap->get_1($this->basicItemData->CATEGORY);
        $this->type = $itemHashMap->get_1($this->basicItemData->TYPE);
        $this->smallImage = $itemHashMap->get_1($this->basicItemData->SMALLIMAGE);
        $this->mediumImage = $itemHashMap->get_1($this->basicItemData->MEDIUMIMAGE);
        $this->largeImage = $itemHashMap->get_1($this->basicItemData->LARGEIMAGE);
        $this->timeEntered = $itemHashMap->get_1(\org\allbinary\business\entry\EntryData::getInstance_0()->TIMECREATED);
        $this->lastModified = $itemHashMap->get_1(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED);
        $this->price = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_1($itemHashMap->get_1($this->basicItemData->PRICE));
        $this->comment = $itemHashMap->get_1($this->basicItemData->COMMENT);
        $this->customs = $itemHashMap->get_1($this->basicItemData->CUSTOMS);
        $this->setDownloads_1($itemHashMap->get_1($this->basicItemData->DOWNLOADS));
        $this->groups = $itemHashMap->get_1($this->basicItemData->GROUPS);
        $this->options = $itemHashMap->get_1($this->basicItemData->OPTIONS);
        $this->permissions = $itemHashMap->get_1($this->basicItemData->PERMISSIONS);
        $this->specials = $itemHashMap->get_1($this->basicItemData->SPECIALS);
        return $this;
    }
    public function jinit_BasicItem_0(): this {
        $this->jinit_Object_0();
        $this->initFields_BasicItem();
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, $this->commonStrings->CONSTRUCTOR);
        }
        $EMPTY = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        $this->itemId = (new \org\allbinary\data\generator\ProductIdGenerator())->jinit_ProductIdGenerator_0()->getNext_0();
        $this->number = \org\allbinary\string\CommonPhoneStrings::getInstance_0()->ZERO;
        $this->inBaskets = $EMPTY;
        $this->weight = $EMPTY;
        $this->enabled = $EMPTY;
        $this->newOrUsed = $EMPTY;
        $this->summary = $EMPTY;
        $this->distributor = $EMPTY;
        $this->idUsedByDistributor = $EMPTY;
        $this->producedBy = $EMPTY;
        $this->productionDate = $EMPTY;
        $this->startProductionDate = $EMPTY;
        $this->description = $EMPTY;
        $this->keywords = $EMPTY;
        $this->category = $EMPTY;
        $this->type = $EMPTY;
        $this->smallImage = $EMPTY;
        $this->mediumImage = $EMPTY;
        $this->largeImage = $EMPTY;
        $this->timeEntered = $EMPTY;
        $this->lastModified = $EMPTY;
        $this->price = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_0();
        $this->comment = $EMPTY;
        $this->customs = $EMPTY;
        $this->setDownloads_1($EMPTY);
        $this->groups = $EMPTY;
        $this->options = $EMPTY;
        $this->permissions = $EMPTY;
        $this->specials = $EMPTY;
        return $this;
    }
    public function setId_1(dynamic $itemId): void {
        $this->itemId = $itemId;
    }
    public function setNumber_1(dynamic $number): void {
        $this->number = $number;
    }
    public function setInBaskets_1(dynamic $value): void {
        $this->inBaskets = $value;
    }
    public function setWeight_1(dynamic $value): void {
        $this->weight = $value;
    }
    public function setNewOrUsed_1(dynamic $value): void {
        $this->newOrUsed = $value;
    }
    public function setSummary_1(dynamic $value): void {
        $this->summary = $value;
    }
    public function setDistributor_1(dynamic $value): void {
        $this->distributor = $value;
    }
    public function setIdUsedByDistributor_1(dynamic $value): void {
        $this->idUsedByDistributor = $value;
    }
    public function setProducedBy_1(dynamic $value): void {
        $this->producedBy = $value;
    }
    public function setProductionDate_1(dynamic $value): void {
        $this->productionDate = $value;
    }
    public function setStartProductionDate_1(dynamic $value): void {
        $this->startProductionDate = $value;
    }
    public function setDescription_1(dynamic $value): void {
        $this->description = $value;
    }
    public function setKeywords_1(dynamic $value): void {
        $this->keywords = $value;
    }
    public function setCategory_1(dynamic $value): void {
        $this->category = $value;
    }
    public function setType_1(dynamic $value): void {
        $this->type = $value;
    }
    public function setSmallImage_1(dynamic $value): void {
        $this->smallImage = $value;
    }
    public function setMediumImage_1(dynamic $value): void {
        $this->mediumImage = $value;
    }
    public function setLargeImage_1(dynamic $value): void {
        $this->largeImage = $value;
    }
    public function setTimeEntered_1(dynamic $value): void {
        $this->timeEntered = $value;
    }
    public function setLastModified_1(dynamic $value): void {
        $this->lastModified = $value;
    }
    public function setPrice_1(dynamic $value): void {
        $this->price = $value;
    }
    public function setComment_1(dynamic $value): void {
        $this->comment = $value;
    }
    public function setCustoms_1(dynamic $value): void {
        $this->customs = $value;
    }
    public function setDownloads_1(dynamic $value): void {
        $this->downloads = $value;
        if ((!\org\allbinary\logic\string\StringValidationUtil::getInstance_0()->isEmpty_1($this->downloads))) {
            $downloadInteger = \java\lang\Integer::valueOf_1($this->downloads);
            if ((\JN::intValue_0($downloadInteger) != 0)) {
                $this->setDownloadable_1(true);
            }
        }
    }
    public function setGroups_1(dynamic $value): void {
        $this->groups = $value;
    }
    public function setOptions_1(dynamic $value): void {
        $this->options = $value;
    }
    public function setPermissions_1(dynamic $value): void {
        $this->permissions = $value;
    }
    public function setSpecials_1(dynamic $value): void {
        $this->specials = $value;
    }
    public function setEnabled_1(dynamic $value): void {
        $this->enabled = $value;
    }
    public function getId_0(): dynamic {
        return $this->itemId;
    }
    public function getNumber_0(): dynamic {
        return $this->number;
    }
    public function getInBaskets_0(): dynamic {
        return $this->inBaskets;
    }
    public function getWeight_0(): dynamic {
        return $this->weight;
    }
    public function getNewOrUsed_0(): dynamic {
        return $this->newOrUsed;
    }
    public function getSummary_0(): dynamic {
        return $this->summary;
    }
    public function getDistributor_0(): dynamic {
        return $this->distributor;
    }
    public function getIdUsedByDistributor_0(): dynamic {
        return $this->idUsedByDistributor;
    }
    public function getProducedBy_0(): dynamic {
        return $this->producedBy;
    }
    public function getProductionDate_0(): dynamic {
        return $this->productionDate;
    }
    public function getStartProductionDate_0(): dynamic {
        return $this->startProductionDate;
    }
    public function getDescription_0(): dynamic {
        return $this->description;
    }
    public function getKeywords_0(): dynamic {
        return $this->keywords;
    }
    public function getCategory_0(): dynamic {
        return $this->category;
    }
    public function getType_0(): dynamic {
        return $this->type;
    }
    public function getSmallImage_0(): dynamic {
        return $this->smallImage;
    }
    public function getMediumImage_0(): dynamic {
        return $this->mediumImage;
    }
    public function getLargeImage_0(): dynamic {
        return $this->largeImage;
    }
    public function getTimeEntered_0(): dynamic {
        return $this->timeEntered;
    }
    public function getLastModified_0(): dynamic {
        return $this->lastModified;
    }
    public function getPrice_0(): dynamic {
        return $this->price;
    }
    public function getComment_0(): dynamic {
        return $this->comment;
    }
    public function getCustoms_0(): dynamic {
        return $this->customs;
    }
    public function getDownloads_0(): dynamic {
        return $this->downloads;
    }
    public function getGroups_0(): dynamic {
        return $this->groups;
    }
    public function getOptions_0(): dynamic {
        return $this->options;
    }
    public function getPermissions_0(): dynamic {
        return $this->permissions;
    }
    public function getSpecials_0(): dynamic {
        return $this->specials;
    }
    public function setDownloadable_1(bool $downloadable): void {
        $this->downloadable = $downloadable;
    }
    public function isDownloadable_0(): bool {
        return $this->downloadable;
    }
    public function getEnabled_0(): dynamic {
        return $this->enabled;
    }
    public function getTotal_0(): dynamic {
        $itemTotal = (new \org\allbinary\business\user\commerce\money\Money())->jinit_Money_1($this->price);
        $itemTotal->multiply_1(\JN::intValue_0(\JR::box('Integer', $this->number)));
        return $itemTotal;
    }
    public function toHashMap_0(): dynamic {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'toHashMap');
        }
        $hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $hashMap->put_2($this->basicItemData->ID, $this->itemId);
        $hashMap->put_2($this->basicItemData->NUMBER, $this->number);
        $hashMap->put_2($this->basicItemData->INBASKETS, $this->inBaskets);
        $hashMap->put_2($this->basicItemData->WEIGHT, $this->weight);
        $hashMap->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->ENABLE, $this->enabled);
        $hashMap->put_2($this->basicItemData->NEWORUSED, $this->newOrUsed);
        $hashMap->put_2($this->basicItemData->SUMMARY, $this->summary);
        $hashMap->put_2($this->basicItemData->DISTRIBUTOR, $this->distributor);
        $hashMap->put_2($this->basicItemData->IDUSEDBYDISTRIBUTOR, $this->idUsedByDistributor);
        $hashMap->put_2($this->basicItemData->PRODUCEDBY, $this->producedBy);
        $hashMap->put_2($this->basicItemData->PRODUCTIONDATE, $this->productionDate);
        $hashMap->put_2($this->basicItemData->STARTPRODUCTIONDATE, $this->startProductionDate);
        $hashMap->put_2($this->basicItemData->DESCRIPTION, $this->description);
        $hashMap->put_2($this->basicItemData->KEYWORDS, $this->keywords);
        $hashMap->put_2($this->basicItemData->CATEGORY, $this->category);
        $hashMap->put_2($this->basicItemData->TYPE, $this->type);
        $hashMap->put_2($this->basicItemData->SMALLIMAGE, $this->smallImage);
        $hashMap->put_2($this->basicItemData->MEDIUMIMAGE, $this->mediumImage);
        $hashMap->put_2($this->basicItemData->LARGEIMAGE, $this->largeImage);
        $calendar = \java\util\Calendar::getInstance_0();
        $time = \JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0()));
        $hashMap->put_2(\org\allbinary\business\entry\EntryData::getInstance_0()->LASTMODIFIED, $time);
        $hashMap->put_2($this->basicItemData->PRICE, $this->price->toString_0());
        $hashMap->put_2($this->basicItemData->COMMENT, $this->comment);
        $hashMap->put_2($this->basicItemData->CUSTOMS, $this->customs);
        $hashMap->put_2($this->basicItemData->DOWNLOADS, $this->getDownloads_0());
        $hashMap->put_2($this->basicItemData->GROUPS, $this->groups);
        $hashMap->put_2($this->basicItemData->OPTIONS, $this->options);
        $hashMap->put_2($this->basicItemData->PERMISSIONS, $this->permissions);
        $hashMap->put_2($this->basicItemData->SPECIALS, $this->specials);
        return $hashMap;
    }
    public function toVector_0(): dynamic {
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->PRODUCTSEARCHLOGGING)) {
            $this->logUtil->putF_3($this->commonStrings->START, $this, 'toVector');
        }
        $values = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $values->add_1($this->itemId);
        $values->add_1($this->number);
        $values->add_1($this->inBaskets);
        $values->add_1($this->weight);
        $values->add_1($this->enabled);
        $values->add_1($this->newOrUsed);
        $values->add_1($this->summary);
        $values->add_1($this->distributor);
        $values->add_1($this->idUsedByDistributor);
        $values->add_1($this->producedBy);
        $values->add_1($this->productionDate);
        $values->add_1($this->startProductionDate);
        $values->add_1($this->description);
        $values->add_1($this->keywords);
        $values->add_1($this->category);
        $values->add_1($this->type);
        $values->add_1($this->getSmallImage_0());
        $values->add_1($this->getMediumImage_0());
        $values->add_1($this->getLargeImage_0());
        $calendar = \java\util\Calendar::getInstance_0();
        $time = \JN::toString_0(\JR::box('Long', $calendar->getTimeInMillis_0()));
        $values->add_1($time);
        $values->add_1($time);
        $values->add_1($this->price->toString_0());
        $values->add_1($this->comment);
        $values->add_1($this->customs);
        $values->add_1($this->getDownloads_0());
        $values->add_1($this->groups);
        $values->add_1($this->options);
        $values->add_1($this->permissions);
        $values->add_1($this->specials);
        return $values;
    }
    public function getKey_0(): dynamic {
        return $this->getId_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_BasicItem(): void {
    \org\allbinary\business\user\commerce\inventory\item\BasicItem::jclinit();
}

