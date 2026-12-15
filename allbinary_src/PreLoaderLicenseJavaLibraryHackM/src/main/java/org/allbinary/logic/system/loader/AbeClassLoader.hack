// Generated Code Do Not Modify
namespace org\allbinary\logic\system\loader;

class AbeClassLoader extends \java\lang\ClassLoader {
    public dynamic $logUtil = null;
    public dynamic $abCryptUtil = null;
    public dynamic $LOAD_CLASS = null;
    public dynamic $ENCRYPTED_EXTENSION = null;
    public dynamic $key = null;
    public static bool $jci_AbeClassLoader = false;
    public static dynamic $classes = null;
    public static dynamic $PATH = null;

    public static function jclinit(): void {
        if (self::$jci_AbeClassLoader) {
            return;
        }
        self::$jci_AbeClassLoader = true;
        self::$classes = \org\allbinary\logic\StdUtil::getInstance_0()->createHashMap_0();
    }

    public function initFields_AbeClassLoader(): this {
        $this->logUtil = \org\allbinary\logic\communication\log\LogUtil::getInstance_0();
        $this->abCryptUtil = \org\allbinary\logic\system\security\AbCryptUtil::getInstance_0();
        $this->LOAD_CLASS = 'loadClass';
        $this->ENCRYPTED_EXTENSION = (\JR::s(\org\allbinary\logic\io\path\AbPathData::getInstance_0()->EXTENSION_SEP) . 'abc');
        return $this;
    }
    public function jinit_AbeClassLoader_2(dynamic $parent, dynamic $key): this {
        $this->jinit_ClassLoader_1($parent);
        $this->initFields_AbeClassLoader();
        $this->key = $key;
        self::$PATH = (\JR::s(\org\allbinary\globals\URLGLOBALS::getWebappPath_0()) . 'WEB-INF/classes/');
        return $this;
    }
    public function findLoadedClass1_1(dynamic $name): dynamic {
        return self::$classes->get_1($name);
    }
    public function loadClass_1(dynamic $name): dynamic {
        return $this->loadClass_2($name, false);
    }
    public function loadClass_2(dynamic $name, bool $resolve): dynamic {
        $loadedWith = 'findLoadedClass1';
        $logBuffer = (new \org\allbinary\logic\communication\log\LogBuffer())->jinit_LogBuffer_0();
        try {
            $myClass = $this->findLoadedClass1_1($name);
            if (($myClass === null)) {
                try {
                    $loadedWith = 'super.loadClass';
                    $normalClass = parent::loadClass_2($name, $resolve);
                    if (($normalClass !== null)) {
                        return $normalClass;
                    }
                } catch (\Throwable $jxN71378) {
                    $jcN71378 = \JR::caught($jxN71378);
                    if (($jcN71378 is \java\lang\ClassNotFoundException)) {
                        $e = $jcN71378;
                    $logBuffer->add_1(\org\allbinary\logic\communication\log\LogFactory::getInstance_4(((('Failed to Load Class: ' . \JR::s($name)) . "\nwith: ") . \JR::s($loadedWith)), $this, $this->LOAD_CLASS, $e));
                    } else if (($jcN71378 is \java\lang\Exception)) {
                        $e = $jcN71378;
                    $logBuffer->add_1(\org\allbinary\logic\communication\log\LogFactory::getInstance_4(((('Failed to Load Class: ' . \JR::s($name)) . "\nwith: ") . \JR::s($loadedWith)), $this, $this->LOAD_CLASS, $e));
                    } else if (($jcN71378 is \java\lang\NoClassDefFoundError)) {
                        $e = $jcN71378;
                    $logBuffer->add_1(\org\allbinary\logic\communication\log\LogFactory::getInstanceF_3(((('NoClassDefFoundError Failed Loaded Class: ' . \JR::s($name)) . "\nwith: ") . \JR::s($loadedWith)), $this, $this->LOAD_CLASS));
                    } else {
                        throw $jxN71378;
                    }
                }
                $classBytes = $this->loadClassBytesFromFile_1($name);
                if (($classBytes === null)) {
                    throw \JR::t((new \java\lang\ClassNotFoundException())->jinit_ClassNotFoundException_1(((('My Bytes not loaded for: ' . \JR::s($name)) . "\nwith: ") . 'loadClassBytes')));
                }
                $myClass = $this->defineClass_4($name, $classBytes, 0, \JR::alen($classBytes));
                if (($myClass === null)) {
                    throw \JR::t((new \java\lang\ClassNotFoundException())->jinit_ClassNotFoundException_1(((('My Class Not Defineable for: ' . \JR::s($name)) . "\nwith: ") . 'loadClassBytes')));
                }
                self::$classes->put_2($name, $myClass);
            } else {
                $logBuffer->add_1(\org\allbinary\logic\communication\log\LogFactory::getInstanceF_3(((('Already Loaded: ' . \JR::s($name)) . "\nwith: ") . \JR::s($loadedWith)), $this, $this->LOAD_CLASS));
            }
            $this->resolveClass_1($myClass);
            return $myClass;
        } catch (\Throwable $jxN71191) {
            $jcN71191 = \JR::caught($jxN71191);
            if (($jcN71191 is \java\lang\Exception)) {
                $e = $jcN71191;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADERERROR)) {
                $logBuffer->logAll_0();
                $this->logUtil->put_4(((('Failure loading: ' . \JR::s($name)) . "\nwith: ") . \JR::s($loadedWith)), $this, $this->LOAD_CLASS, $e);
            }
            return null;
            } else {
                throw $jxN71191;
            }
        }
    }
    public function loadClassBytesFromFile_1(dynamic $name): dynamic {
        $in = \JR::nul();
        $cname = \org\allbinary\logic\string\StringUtil::getInstance_0()->EMPTY_STRING;
        try {
            $cname = ((\JR::s(self::$PATH) . \JR::s(\JS::replace_2($name, 46, \org\allbinary\logic\io\path\AbPathData::getInstance_0()->SEPARATORCHAR))) . \JR::s($this->ENCRYPTED_EXTENSION));
            $in = (new \java\io\FileInputStream())->jinit_FileInputStream_1($cname);
            $decrypted = $this->abCryptUtil->decrypt_2($in, $this->key);
            return $decrypted;
        } catch (\Throwable $jxN72645) {
            $jcN72645 = \JR::caught($jxN72645);
            if (($jcN72645 is \java\io\IOException)) {
                $e = $jcN72645;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADERERROR)) {
                $this->logUtil->put_4(((('(Before LogBuffer Output) Failure loading Encrypted: ' . \JR::s($name)) . ' File: ') . \JR::s($cname)), 'AbeClassLoader', 'loadClassBytes', $e);
            }
            \org\allbinary\logic\io\StreamUtil::getInstance_0()->close_1($in);
            } else if (($jcN72645 is \java\lang\Exception)) {
                $e = $jcN72645;
            $loadedWith = 'loadClassBytes';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADERERROR)) {
                $this->logUtil->put_4(((((('(Before LogBuffer Output) Failed to Loaded Class: ' . \JR::s($name)) . ' File: ') . \JR::s($cname)) . "\nwith: ") . \JR::s($loadedWith)), $this, 'loadClassBytes', $e);
            }
            } else if (($jcN72645 is \java\lang\NoClassDefFoundError)) {
                $e = $jcN72645;
            $loadedWith = 'loadClassBytes';
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADERERROR)) {
                $this->logUtil->putF_3(((((('(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ' . \JR::s($name)) . ' File: ') . \JR::s($cname)) . "\nwith: ") . \JR::s($loadedWith)), $this, 'loadClassBytes');
            }
            } else {
                throw $jxN72645;
            }
        }
        return null;
    }
    public function oldLoadClass_2(dynamic $name, bool $resolve): dynamic {
        $loadedWith = 'findLoadedClass1';
        try {
            $myClass = $this->findLoadedClass1_1($name);
            if (($myClass === null)) {
                try {
                    $loadedWith = 'super.loadClass';
                    $normalClass = parent::loadClass_2($name, $resolve);
                    if (($normalClass !== null)) {
                        return $normalClass;
                    }
                } catch (\Throwable $jxN73881) {
                    $jcN73881 = \JR::caught($jxN73881);
                    if (($jcN73881 is \java\lang\ClassNotFoundException)) {
                        $e = $jcN73881;
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADER)) {
                        $this->logUtil->putF_3(((('Failed Loaded Class: ' . \JR::s($name)) . ' with: ') . \JR::s($loadedWith)), $this, $this->LOAD_CLASS);
                    }
                    } else if (($jcN73881 is \java\lang\Exception)) {
                        $e = $jcN73881;
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADER)) {
                        $this->logUtil->putF_3(((('Failed Loaded Class: ' . \JR::s($name)) . ' with: ') . \JR::s($loadedWith)), $this, $this->LOAD_CLASS);
                    }
                    } else if (($jcN73881 is \java\lang\NoClassDefFoundError)) {
                        $e = $jcN73881;
                    if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADER)) {
                        $this->logUtil->putF_3(((('Failed Loaded Class: ' . \JR::s($name)) . ' with: ') . \JR::s($loadedWith)), $this, $this->LOAD_CLASS);
                    }
                    } else {
                        throw $jxN73881;
                    }
                }
                $loadedWith = 'loadClassBytes';
                $classBytes = $this->loadClassBytesFromFile_1($name);
                if (($classBytes === null)) {
                    throw \JR::t((new \java\lang\ClassNotFoundException())->jinit_ClassNotFoundException_1(('Bytes not loaded for: ' . \JR::s($name))));
                }
                $myClass = $this->defineClass_4($name, $classBytes, 0, \JR::alen($classBytes));
                if (($myClass === null)) {
                    throw \JR::t((new \java\lang\ClassNotFoundException())->jinit_ClassNotFoundException_1(('Class Not Defineable for: ' . \JR::s($name))));
                }
                self::$classes->put_2($name, $myClass);
            } else {
                if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADER)) {
                    $this->logUtil->putF_3(((('Already Loaded: ' . \JR::s($name)) . ' with: ') . \JR::s($loadedWith)), $this, $this->LOAD_CLASS);
                }
            }
            $this->resolveClass_1($myClass);
            return $myClass;
        } catch (\Throwable $jxN73648) {
            $jcN73648 = \JR::caught($jxN73648);
            if (($jcN73648 is \java\lang\Exception)) {
                $e = $jcN73648;
            if (\JV::contains_1(\org\allbinary\logic\communication\log\config\type\LogConfigTypes::$LOGGING, \org\allbinary\logic\communication\log\config\type\LogConfigTypeFactory::getInstance_0()->LOADERERROR)) {
                $this->logUtil->put_4(('Failure loading: ' . \JR::s($name)), 'AbeClassLoader', $this->LOAD_CLASS, $e);
            }
            return null;
            } else {
                throw $jxN73648;
            }
        }
    }
}

<<__DynamicallyCallable>>
function jclinit_AbeClassLoader(): void {
    \org\allbinary\logic\system\loader\AbeClassLoader::jclinit();
}

