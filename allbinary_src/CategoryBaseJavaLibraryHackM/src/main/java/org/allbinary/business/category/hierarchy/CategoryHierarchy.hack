// Generated Code Do Not Modify
namespace org\allbinary\business\category\hierarchy;

class CategoryHierarchy extends \java\lang\Object_ implements \org\allbinary\business\category\hierarchy\CategoryHierarchyInterface {
    public dynamic $rootCategoryInterface = null;
    public dynamic $parentCategoryInterface = null;
    public int $level = 0;
    public static bool $jci_CategoryHierarchy = false;

    public static function jclinit(): void {
        if (self::$jci_CategoryHierarchy) {
            return;
        }
        self::$jci_CategoryHierarchy = true;
    }

    public function initFields_CategoryHierarchy(): this {
        return $this;
    }
    public function jinit_CategoryHierarchy_2(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryHierarchy();
        $this->level = 0;
        $this->setRoot_1($rootCategoryInterface);
        $this->setParent_1($parentCategoryInterface);
        return $this;
    }
    public function jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_int(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, int $level): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryHierarchy();
        $this->level = $level;
        $this->setRoot_1($rootCategoryInterface);
        $this->setParent_1($parentCategoryInterface);
        return $this;
    }
    public function jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_HashMap(dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPropertiesHashMap): this {
        $this->jinit_Object_0();
        $this->initFields_CategoryHierarchy();
        $levelString = \org\allbinary\logic\string\StringUtil::getInstance_0()->getNonNull_1($categoryPropertiesHashMap->get_1(\org\allbinary\business\category\CategoryData::getInstance_0()->LEVEL));
        $this->level = \JV::intValue_0(\java\lang\Integer::valueOf_1($levelString));
        $this->setRoot_1($rootCategoryInterface);
        $this->setParent_1($parentCategoryInterface);
        return $this;
    }
    public function getLevel_0(): int {
        return $this->level;
    }
    public function getLevelString_0(): dynamic {
        return \java\lang\Integer::toString_1($this->level);
    }
    public function setLevel_1(int $level): void {
        $this->level = $level;
    }
    public function setParent_1(dynamic $categoryInterface): void {
        $this->parentCategoryInterface = $categoryInterface;
    }
    public function setRoot_1(dynamic $categoryInterface): void {
        $this->rootCategoryInterface = $categoryInterface;
    }
    public function getRoot_0(): dynamic {
        return $this->rootCategoryInterface;
    }
    public function getParent_0(): dynamic {
        return $this->parentCategoryInterface;
    }
    public function jinit_CategoryHierarchy_3(dynamic $a1, dynamic $a2, mixed $a3): this {
        if ((\JR::isA($a1, 'CategoryInterface') || $a1 === null) && (\JR::isA($a2, 'CategoryInterface') || $a2 === null) && \JR::isInt($a3)) {
            return $this->jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_int($a1, $a2, \JR::asInt($a3));
        }
        if ((\JR::isA($a1, 'CategoryInterface') || $a1 === null) && (\JR::isA($a2, 'CategoryInterface') || $a2 === null) && (\JR::isA($a3, 'HashMap') || $a3 === null)) {
            return $this->jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_HashMap($a1, $a2, \JR::dyn($a3));
        }
        return $this->jinit_CategoryHierarchy_3_CategoryInterface_CategoryInterface_int($a1, $a2, \JR::asInt($a3));
    }
}

<<__DynamicallyCallable>>
function jclinit_CategoryHierarchy(): void {
    \org\allbinary\business\category\hierarchy\CategoryHierarchy::jclinit();
}

