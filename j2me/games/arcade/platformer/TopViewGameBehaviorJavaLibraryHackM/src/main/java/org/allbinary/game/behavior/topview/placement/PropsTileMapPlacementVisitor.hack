// Generated Code Do Not Modify
namespace org\allbinary\game\behavior\topview\placement;

class PropsTileMapPlacementVisitor extends \org\allbinary\game\behavior\topview\placement\TileMapPlacementVisitor {
    public dynamic $logUtil = null;
    public dynamic $randomFactory = null;
    public static bool $jci_PropsTileMapPlacementVisitor = false;

    public static function jclinit(): void {
        if (self::$jci_PropsTileMapPlacementVisitor) {
            return;
        }
        self::$jci_PropsTileMapPlacementVisitor = true;
    }

    public function initFields_PropsTileMapPlacementVisitor(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->randomFactory = \org\allbinary\game\rand\MyRandomFactory::getInstance_0();
        return $this;
    }

    public function jinit_PropsTileMapPlacementVisitor_0(): this {
        $this->jinit_TileMapPlacementVisitor_0();
        $this->initFields_PropsTileMapPlacementVisitor();
        return $this;
    }
    public function visit_2(dynamic $lastMap, dynamic $mapData): void {
        $layerIndex = 0;
        $tileLayer = ($lastMap->getLayer_1($layerIndex));
        $mapArray = $tileLayer->getMapArray_0();
        $size = \JR::alen($mapData);
        $size2 = \JR::alen($mapData->a[0]);
        $index = 0;
        for (; ($index < $size); $index = \JR::i32($index + 1)) {
            $index2 = 0;
            for (; ($index2 < $size2); $index2 = \JR::i32($index2 + 1)) {
                if (($mapArray->a[$index]->a[$index2] == 14)) {
                } else {
                    $this->visit2_4($mapArray, $mapData, $index, $index2);
                }
                if ((\JR::irem($index, 7) == 0)) {
                    if (($mapArray->a[$index]->a[$index2] == 19)) {
                        $randomInt = $this->randomFactory->getAbsoluteNextIntAllowZero_1(3);
                        if (($randomInt == 0)) {
                            $mapData->a[$index]->a[$index2] = 1;
                        } else if (($randomInt == 1)) {
                            $mapData->a[$index]->a[$index2] = 81;
                        } else if (($randomInt == 2)) {
                            $mapData->a[$index]->a[$index2] = 97;
                        }
                    } else if (($mapArray->a[$index]->a[$index2] == 17)) {
                        $randomInt = $this->randomFactory->getAbsoluteNextIntAllowZero_1(3);
                        if (($randomInt == 0)) {
                            $mapData->a[$index]->a[$index2] = 17;
                        } else if (($randomInt == 1)) {
                            $mapData->a[$index]->a[$index2] = 81;
                        } else if (($randomInt == 2)) {
                            $mapData->a[$index]->a[$index2] = 97;
                        }
                    }
                }
                if ((\JR::irem($index2, 7) == 0)) {
                    if (($mapArray->a[$index]->a[$index2] == 34)) {
                        $randomInt = $this->randomFactory->getAbsoluteNextIntAllowZero_1(4);
                        if (($randomInt == 0)) {
                            $mapData->a[$index]->a[$index2] = 33;
                        } else if (($randomInt == 1)) {
                            $mapData->a[$index]->a[$index2] = 65;
                        } else if (($randomInt == 2)) {
                            $mapData->a[$index]->a[$index2] = 81;
                        } else if (($randomInt == 3)) {
                            $mapData->a[$index]->a[$index2] = 97;
                        }
                    }
                }
            }
        }
    }
    public function visit2_4(dynamic $mapArray, dynamic $mapData, int $index, int $index2): void {
        $commonStrings = \org\allbinary\string\CommonStrings::getInstance_0();
        $countX = 0;
        $countY = 0;
        $index3 = \JR::i32($index - 1);
        $index4 = \JR::i32($index2 - 1);
        for (; ($index4 > 0); $index4 = \JR::i32($index4 - 1)) {
            $index3 = \JR::i32($index3 - 1);
            if ((($index3 < 0) || ($index4 < 0))) {
                return;
            }
            if ((($mapArray->a[$index3]->a[$index4] != 14) || ($mapData->a[$index3]->a[$index4] != 0))) {
                if ((($countX > 10) && ($countY > 10))) {
                    $index5 = \JR::i32($index3 + 1);
                    for (; ($index5 < \JR::i32($index - 1)); $index5 = \JR::i32($index5 + 1)) {
                        $index6 = \JR::i32($index4 + 1);
                        for (; ($index6 < \JR::i32($index2 - 1)); $index6 = \JR::i32($index6 + 1)) {
                            if ((($mapArray->a[$index5]->a[$index6] != 14) || ($mapData->a[$index5]->a[$index6] != 0))) {
                                return;
                            }
                        }
                    }
                    $x = \JR::i32($index - (\JR::idiv($countX, 2)));
                    $y = \JR::i32($index2 - (\JR::idiv($countY, 2)));
                    if ((((($x >= 0) && ($y >= 0)) && ($x < \JR::alen($mapData))) && ($y < \JR::alen($mapData->a[0])))) {
                    }
                }
                return;
            }
            $countY = \JR::i32($countY + 1);
            $countX = \JR::i32($countX + 1);
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_PropsTileMapPlacementVisitor(): void {
    \org\allbinary\game\behavior\topview\placement\PropsTileMapPlacementVisitor::jclinit();
}

