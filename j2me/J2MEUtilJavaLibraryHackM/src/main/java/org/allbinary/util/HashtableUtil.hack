// Generated Code Do Not Modify
namespace org\allbinary\util;

class HashtableUtil extends \java\lang\Object_ {
    public dynamic $enumerationUtil = null;
    public static bool $jci_HashtableUtil = false;
    public static dynamic $instance = null;

    public static function jclinit(): void {
        if (self::$jci_HashtableUtil) {
            return;
        }
        self::$jci_HashtableUtil = true;
        self::$instance = (new \org\allbinary\util\HashtableUtil())->jinit_HashtableUtil_0();
    }

    public function initFields_HashtableUtil(): this {
        $this->enumerationUtil = \org\allbinary\util\EnumerationUtil::getInstance_0();
        return $this;
    }

    public function jinit_HashtableUtil_0(): this {
        $this->jinit_Object_0();
        $this->initFields_HashtableUtil();
        return $this;
    }
    public static function getInstance_0(): dynamic {
        return self::$instance;
    }
    public function putAll_2(dynamic $fromHashtable, dynamic $hashtable): void {
        $enumeration = $fromHashtable->keys_0();
        $keyCanBeNull = \JR::nul();
        $valueCanBeNull = \JR::nul();
        while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
            $keyCanBeNull = $this->enumerationUtil->nextElement_1($enumeration);
            $valueCanBeNull = $hashtable->get_1($keyCanBeNull);
            if (($valueCanBeNull === null)) {
            } else {
                $hashtable->put_2($keyCanBeNull, $valueCanBeNull);
            }
        }
    }
    public function getKeysAsArray_1(dynamic $hashtable): dynamic {
        $objectArray = \JR::newArray($hashtable->size_0(), null);
        $index = 0;
        $enumeration = $hashtable->keys_0();
        while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
            $objectArray->a[\JR::postIncI(inout $index, +1, 'INT')] = $this->enumerationUtil->nextElement_1($enumeration);
        }
        return $objectArray;
    }
    public function getKeysAsList_1(dynamic $hashtable): dynamic {
        $list = (new \org\allbinary\util\BasicArrayListS())->jinit_BasicArrayListS_1($hashtable->size_0());
        $enumeration = $hashtable->keys_0();
        while ($this->enumerationUtil->hasMoreElements_1($enumeration)) {
            $list->add_1($this->enumerationUtil->nextElement_1($enumeration));
        }
        return $list;
    }
}

<<__DynamicallyCallable>>
function jclinit_HashtableUtil(): void {
    \org\allbinary\util\HashtableUtil::jclinit();
}

