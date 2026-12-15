// Generated Code Do Not Modify
namespace org\allbinary\logic\java\jar;

class JarUtil extends \java\lang\Object_ {
    public dynamic $jarURL = null;
    public static bool $jci_JarUtil = false;

    public static function jclinit(): void {
        if (self::$jci_JarUtil) {
            return;
        }
        self::$jci_JarUtil = true;
    }

    public function initFields_JarUtil(): this {
        return $this;
    }
    public function jinit_JarUtil_1(dynamic $jarURL): this {
        $this->jinit_Object_0();
        $this->initFields_JarUtil();
        $this->jarURL = $jarURL;
        return $this;
    }
    public function show_0(): void {
        $cache = \JR::newArray(1024, 0);
        try {
            $conn = $this->jarURL->openConnection_0();
            $jis = (new \java\util\jar\JarInputStream())->jinit_JarInputStream_1($conn->getInputStream_0());
            while (true) {
                $entry = $jis->getNextJarEntry_0();
                if (($entry !== null)) {
                    if ((!$entry->isDirectory_0())) {
                        $offset = 0;
                        $i = 0;
                        while (((((int)\JR::setL(inout $i, (int)($jis->read_3($cache, $offset, \JR::i32(\JR::alen($cache) - $offset)))))) != -1)) {
                            $offset = \JR::i32($offset + $i);
                            if (($offset >= \JR::alen($cache))) {
                                $newcache = \JR::newArray(\JR::i32(\JR::alen($cache) + 1024), 0);
                                \java\lang\System::arraycopy_5($cache, 0, $newcache, 0, \JR::alen($cache));
                                $cache = $newcache;
                            }
                        }
                        $tmp = \JR::newArray($offset, 0);
                        \java\lang\System::arraycopy_5($cache, 0, $tmp, 0, $offset);
                        \java\lang\System::$out->println_1($entry->getName_0());
                    }
                } else {
                    break;
                }
            }
        } catch (\Throwable $jxN67114) {
            $jcN67114 = \JR::caught($jxN67114);
            if (($jcN67114 is \java\io\IOException)) {
                $ex = $jcN67114;
            \java\lang\System::$err->println_1($ex);
            $ex->printStackTrace_0();
            } else {
                throw $jxN67114;
            }
        }
    }
    public static function main_1(dynamic $args): void {
        (new \org\allbinary\logic\java\jar\JarUtil())->jinit_JarUtil_1((new \java\net\URL())->jinit_URL_1('file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar'))->show_0();
    }
}

<<__DynamicallyCallable>>
function jclinit_JarUtil(): void {
    \org\allbinary\logic\java\jar\JarUtil::jclinit();
}

