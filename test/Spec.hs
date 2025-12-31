{-# LANGUAGE OverloadedStrings #-}

import Test.Tasty
import Test.Tasty.HUnit
import WhichLang (whichLanguagePure)

main :: IO ()
main = defaultMain tests

tests :: TestTree
tests =
  testGroup
    "WhichLang"
    [ testCase "detects languages correctly" $ do
        whichLanguagePure "Hello, world!" @?= "eng"
        whichLanguagePure "Bonjour, le monde!" @?= "fra"
        whichLanguagePure "Hallo, Welt!" @?= "deu"
        whichLanguagePure "こんにちは世界" @?= "jpn"
        whichLanguagePure "你好，世界" @?= "cmn"
        whichLanguagePure "Merhaba, dünya!" @?= "tur"
        whichLanguagePure "Hallo, Welt!" @?= "deu"
        whichLanguagePure "Ciao, mondo!" @?= "nld"
    ]
