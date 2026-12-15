// Generated Code Do Not Modify
namespace org\allbinary\business\category\store\theme;

class StoreThemeCategory extends \org\allbinary\business\category\Category_ implements \org\allbinary\business\category\store\theme\StoreThemeCategoryInterface {
    public dynamic $transformInfoInterface = null;
    public dynamic $themeVector = null;
    public static bool $jci_StoreThemeCategory = false;

    public static function jclinit(): void {
        if (self::$jci_StoreThemeCategory) {
            return;
        }
        self::$jci_StoreThemeCategory = true;
    }

    public function initFields_StoreThemeCategory(): this {
        return $this;
    }
    public function jinit_StoreThemeCategory_3(dynamic $transformInfoInterface, dynamic $categoryPropertiesFactoryInterface, int $level): this {
        $this->jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        $this->initFields_StoreThemeCategory();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->themeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_StoreThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface(dynamic $transformInfoInterface, dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPropertiesFactoryInterface): this {
        $this->jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        $this->initFields_StoreThemeCategory();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->themeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        return $this;
    }
    public function jinit_StoreThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int(dynamic $transformInfoInterface, dynamic $node, dynamic $categoryPropertiesFactoryInterface, int $level): this {
        $this->jinit_Category_2($categoryPropertiesFactoryInterface, $level);
        $this->initFields_StoreThemeCategory();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->themeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->addThemes_1($node);
        return $this;
    }
    public function jinit_StoreThemeCategory_5(dynamic $transformInfoInterface, dynamic $node, dynamic $rootCategoryInterface, dynamic $parentCategoryInterface, dynamic $categoryPropertiesFactoryInterface): this {
        $this->jinit_Category_3($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
        $this->initFields_StoreThemeCategory();
        $this->transformInfoInterface = $transformInfoInterface;
        $this->themeVector = (new \org\allbinary\util\BasicArrayListD())->jinit_BasicArrayListD_0();
        $this->addThemes_1($node);
        return $this;
    }
    public function getTransformInfoInterface_0(): dynamic {
        return $this->transformInfoInterface;
    }
    public function addThemes_1(dynamic $node): void {
        $themesNode = \org\allbinary\data\tree\dom\DomSearchHelper::getNode_2(\org\allbinary\logic\visual\theme\ThemesData::getInstance_0()->NAME, $node->getChildNodes_0());
        $nodeList = $themesNode->getChildNodes_0();
        $index = 0;
        for (; ($index < $nodeList->getLength_0()); $index = \JR::i32($index + 1)) {
            $themeNode = $nodeList->item_1($index);
            if ((\JV::compareTo_1($themeNode->getNodeName_0(), \org\allbinary\logic\visual\theme\ThemeData::getInstance_0()->NAME) == 0)) {
                $this->themeVector->add_1((new \org\allbinary\logic\visual\theme\ThemeValidation())->jinit_ThemeValidation_2($this, $themeNode));
            }
        }
    }
    public function addTheme_1(dynamic $themeValidation): void {
        $this->themeVector->add_1($themeValidation);
    }
    public function getThemes_0(): dynamic {
        return $this->themeVector;
    }
    public function isValid_0(): dynamic {
        if ((!\JV::booleanValue_0(parent::isValid_0()))) {
            return false;
        }
        return true;
    }
    public function toHashMap_0(): dynamic {
        $categoryHashMap = parent::toHashMap_0();
        $categoryHashMap->put_2(\org\allbinary\logic\visual\theme\ThemesData::getInstance_0()->NAME, $this->themeVector);
        return $categoryHashMap;
    }
    public function toVector_0(): dynamic {
        $categoryVector = parent::toVector_0();
        return $categoryVector;
    }
    public function jinit_StoreThemeCategory_4(dynamic $a1, dynamic $a2, dynamic $a3, mixed $a4): this {
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'Node') || $a2 === null) && (\JR::isA($a3, 'CategoryPropertiesFactoryInterface') || $a3 === null) && \JR::isInt($a4)) {
            return $this->jinit_StoreThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int($a1, $a2, $a3, \JR::asInt($a4));
        }
        if ((\JR::isA($a1, 'TransformInfoInterface') || $a1 === null) && (\JR::isA($a2, 'CategoryInterface') || $a2 === null) && (\JR::isA($a3, 'CategoryInterface') || $a3 === null) && (\JR::isA($a4, 'CategoryPropertiesFactoryInterface') || $a4 === null)) {
            return $this->jinit_StoreThemeCategory_4_TransformInfoInterface_CategoryInterface_CategoryInterface_CategoryPropertiesFactoryInterface($a1, $a2, $a3, \JR::dyn($a4));
        }
        return $this->jinit_StoreThemeCategory_4_TransformInfoInterface_Node_CategoryPropertiesFactoryInterface_int($a1, $a2, $a3, \JR::asInt($a4));
    }
}

<<__DynamicallyCallable>>
function jclinit_StoreThemeCategory(): void {
    \org\allbinary\business\category\store\theme\StoreThemeCategory::jclinit();
}

