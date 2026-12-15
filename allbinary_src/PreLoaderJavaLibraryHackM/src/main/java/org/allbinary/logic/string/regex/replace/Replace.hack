// Generated Code Do Not Modify
namespace org\allbinary\logic\string\regex\replace;

class Replace extends \java\lang\Object_ {
    public dynamic $logUtil = null;
    public dynamic $j2seUtil = null;
    public dynamic $REPLACERS_ = null;
    public dynamic $ALL = null;
    public dynamic $FOUND_KEY = null;
    public dynamic $hashMap = null;
    public static bool $jci_Replace = false;

    public static function jclinit(): void {
        if (self::$jci_Replace) {
            return;
        }
        self::$jci_Replace = true;
    }

    public function initFields_Replace(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->j2seUtil = \org\allbinary\J2SEUtil::getInstance_0();
        $this->REPLACERS_ = 'Replacers: ';
        $this->ALL = 'all';
        $this->FOUND_KEY = 'found key total: ';
        return $this;
    }
    public function jinit_Replace_2_String_String(dynamic $key, dynamic $value): this {
        $this->jinit_Object_0();
        $this->initFields_Replace();
        $this->hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $this->hashMap->put_2(\JR::arr(vec[$key]), \JR::arr(vec[$value]));
        return $this;
    }
    public function jinit_Replace_2_StringA_StringA(dynamic $keys, dynamic $values): this {
        $this->jinit_Object_0();
        $this->initFields_Replace();
        $this->hashMap = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
        $this->hashMap->put_2($keys, $values);
        return $this;
    }
    public function jinit_Replace_1(dynamic $hashMap): this {
        $this->jinit_Object_0();
        $this->initFields_Replace();
        $this->hashMap = $hashMap;
        return $this;
    }
    public function all_1(dynamic $replace): dynamic {
        return $this->upTo_2($replace, \java\lang\Integer::$MIN_VALUE);
    }
    public function upTo_2(dynamic $replace, int $total): dynamic {
        $newStringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $totalNumberOfReplaces = 0;
        $keys = \JR::nul();
        $values = \JR::nul();
        $keyArray = $this->j2seUtil->getHashMapAsArray_1($this->hashMap);
        $size = \JR::alen($keyArray);
        $index2 = 0;
        for (; ($index2 < $size); $index2 = \JR::i32($index2 + 1)) {
            $keys = $keyArray->a[$index2];
            $values = $this->hashMap->get_1($keys);
            $foundTotal = 0;
            $index = 0;
            $nextKey = \JR::nul();
            $end = 0;
            $nextSecondKey = \JR::nul();
            $begin2 = 0;
            while (($index < \JS::length_0($replace))) {
                $begin = \JS::indexOf_2($replace, $keys->a[0], $index);
                if (($begin != -1)) {
                    $foundTotal = ($foundTotal + 1);
                    if ((\JR::irem($foundTotal, 100) == 0)) {
                        \java\lang\System::$out->println_1((\JR::s($this->FOUND_KEY) . ($foundTotal)));
                    }
                    $nextKey = $keys->a[0];
                    $end = \JR::i32($begin + \JS::length_0($nextKey));
                    $newStringBuffer->delete_2(0, $newStringBuffer->length_0());
                    $newStringBuffer->append_1(\JS::substring_2($replace, 0, $begin));
                    $newStringBuffer->append_1($values->a[0]);
                    $index = $newStringBuffer->length_0();
                    $newStringBuffer->append_1(\JS::substring_2($replace, $end, \JS::length_0($replace)));
                    $replace = $newStringBuffer->toString_0();
                    if ((\JR::alen($keys) > 1)) {
                        $nextSecondKey = $keys->a[1];
                        $begin2 = \JS::indexOf_2($replace, $nextSecondKey, $index);
                        if (($begin2 != -1)) {
                            $end2 = \JR::i32($begin2 + \JS::length_0($nextSecondKey));
                            $newStringBuffer->delete_2(0, $newStringBuffer->length_0());
                            $newStringBuffer->append_1(\JS::substring_2($replace, 0, $begin2));
                            $newStringBuffer->append_1($values->a[1]);
                            $index = $newStringBuffer->length_0();
                            $newStringBuffer->append_1(\JS::substring_2($replace, $end2, \JS::length_0($replace)));
                            $replace = $newStringBuffer->toString_0();
                        }
                    }
                    $totalNumberOfReplaces = \JR::i32($totalNumberOfReplaces + 1);
                    if ((($total != \java\lang\Integer::$MIN_VALUE) && ($totalNumberOfReplaces >= $total))) {
                        break;
                    }
                } else {
                    break;
                }
            }
        }
        if (($totalNumberOfReplaces > 0)) {
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->REPLACE)) {
                $this->logUtil->putF_3(('Total Number Of Replaces: ' . ($totalNumberOfReplaces)), $this, $this->ALL);
            }
        }
        return $replace;
    }
    public function line_1(dynamic $replace): dynamic {
        $newStringBuffer = (new \org\allbinary\logic\string\StringMaker())->jinit_StringMaker_0();
        $totalNumberOfReplaces = 0;
        $key = \JR::nul();
        $value = \JR::nul();
        $keyArray = $this->j2seUtil->getHashMapAsArray_1($this->hashMap);
        $size = \JR::alen($keyArray);
        $index2 = 0;
        for (; ($index2 < $size); $index2 = \JR::i32($index2 + 1)) {
            $key = $keyArray->a[$index2];
            $value = $this->hashMap->get_1($key);
            $index = 0;
            while (($index < \JS::length_0($replace))) {
                $newStringBuffer->delete_2(0, $newStringBuffer->length_0());
                $begin = \JS::indexOf_2($replace, $key, $index);
                if (($begin != -1)) {
                    \java\lang\System::$out->println_1($this->FOUND_KEY);
                    $end = \JR::i32(\JS::indexOf_2($replace, 10, \JR::i32($begin + \JS::length_0($key))) + 1);
                    if (($end >= 0)) {
                        $newStringBuffer->append_1(\JS::substring_2($replace, 0, $begin));
                        $index = $newStringBuffer->length_0();
                        $newStringBuffer->append_1(\JS::substring_2($replace, $end, \JS::length_0($replace)));
                        $replace = $newStringBuffer->toString_0();
                        $totalNumberOfReplaces = \JR::i32($totalNumberOfReplaces + 1);
                    }
                } else {
                    break;
                }
            }
        }
        if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->REPLACE)) {
            $this->logUtil->putF_3(('Total Number Of Replaces: ' . ($totalNumberOfReplaces)), $this, $this->ALL);
        }
        return $replace;
    }
    public static function main_1(dynamic $args): void {
        try {
            $stringUtil = \org\allbinary\logic\string\StringUtil::getInstance_0();
            $appUrlGlobals = (new \org\allbinary\globals\AppUrlGlobals())->jinit_AppUrlGlobals_0();
            $appUrlGlobals->setWebappPath_1('G:/mnt/bc/mydev/work/allbinary_src/ToolsJavaLibrary/tools');
            \org\allbinary\globals\URLGLOBALS::init_1($appUrlGlobals);
            $testString = "\"super gun\" big tank \"goodgunriflegun";
            $replace = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2('gun', 'abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz');
            \java\lang\System::$out->println_1(('Old String: ' . \JR::s($testString)));
            $testString = $replace->all_1($testString);
            \java\lang\System::$out->println_1(('New String: ' . \JR::s($testString)));
            $replaceCat = (new \org\allbinary\logic\string\regex\replace\Replace())->jinit_Replace_2('abcdefghijklmnopqrstuxwxyzabcdefghijklmnopqrstuxwxyz', $stringUtil->EMPTY_STRING);
            $testString = $replaceCat->all_1($testString);
            \java\lang\System::$out->println_1(('New String: ' . \JR::s($testString)));
        } catch (\Throwable $jxN73834) {
            $jcN73834 = \JR::caught($jxN73834);
            if (($jcN73834 is \java\lang\Exception)) {
                $e = $jcN73834;
            } else {
                throw $jxN73834;
            }
        }
    }
    public function jinit_Replace_2(dynamic $a1, dynamic $a2): this {
        if ((\JR::isStr($a1) || $a1 === null) && (\JR::isStr($a2) || $a2 === null)) {
            return $this->jinit_Replace_2_String_String($a1, $a2);
        }
        if ((\JR::isArr($a1) || $a1 === null) && (\JR::isArr($a2) || $a2 === null)) {
            return $this->jinit_Replace_2_StringA_StringA($a1, $a2);
        }
        return $this->jinit_Replace_2_String_String($a1, $a2);
    }
}

<<__DynamicallyCallable>>
function jclinit_Replace(): void {
    \org\allbinary\logic\string\regex\replace\Replace::jclinit();
}

