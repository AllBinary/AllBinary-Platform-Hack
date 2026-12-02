// Generated Code Do Not Modify
namespace org\allbinary\media\graphics\geography\pathfinding;

class PathFindingNode extends \java\lang\Object_ {
    public dynamic $parent = null;
    public dynamic $geographicMapCellPosition = null;
    public static bool $jci_PathFindingNode = false;

    public static function jclinit(): void {
        if (self::$jci_PathFindingNode) {
            return;
        }
        self::$jci_PathFindingNode = true;
    }

    public function initFields_PathFindingNode(): this {
        $this->parent = \org\allbinary\logic\NullUtil::getInstance_0()->NULL_OBJECT;
        $this->geographicMapCellPosition = \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        return $this;
    }
    public function jinit_PathFindingNode_2(dynamic $parent, dynamic $geographicMapCellPosition): this {
        $this->jinit_Object_0();
        $this->initFields_PathFindingNode();
        $this->parent = $parent;
        $this->setGeographicMapCellPositionP_1($geographicMapCellPosition);
        if ((\JR::same($this->geographicMapCellPosition, \org\allbinary\media\graphics\geography\map\SimpleGeographicMapCellPositionFactory::$NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            throw \JR::t((new \java\lang\Exception())->jinit_Exception_1('No GeographicMapCellPosition'));
        }
        return $this;
    }
    public function getParentP_0(): dynamic {
        return $this->parent;
    }
    public function setGeographicMapCellPositionP_1(dynamic $geographicMapCellPosition): void {
        $this->geographicMapCellPosition = $geographicMapCellPosition;
    }
    public function toString_0(): dynamic {
        $stringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $stringBuffer->append_1(\JR::getClass($this)->getName_0());
        $stringBuffer->append_1(\org\allbinary\string\CommonLabels::getInstance_0()->COLON_SEP);
        $stringBuffer->append_1(' Path: ');
        $stringBuffer->append_1($this->geographicMapCellPosition->toString_0());
        $pathFindingNode = $this->getParentP_0();
        while (($pathFindingNode !== null)) {
            $stringBuffer->append_1(\JV::toString_0($pathFindingNode->geographicMapCellPosition));
            $stringBuffer->append_1(\org\allbinary\string\CommonSeps::getInstance_0()->SPACE);
            $pathFindingNode = $pathFindingNode->getParentP_0();
        }
        return $stringBuffer->toString_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_PathFindingNode(): void {
    \org\allbinary\media\graphics\geography\pathfinding\PathFindingNode::jclinit();
}

