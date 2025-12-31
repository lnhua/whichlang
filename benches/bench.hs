{-# LANGUAGE OverloadedStrings #-}

import Test.Tasty.Bench
import Data.Text (Text)
import qualified WhichLang

-- Test data exactly matching the Rust benchmark
asciiShort :: Text
asciiShort = "It is a long established fact"

asciiMedium :: Text
asciiMedium = "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like)."

jpShort :: Text
jpShort = "日本ごです。　とても素敵な言葉ですね"

jpMedium :: Text
jpMedium = "日本ごです。　和名の由来は、太陽の動きにつれてその方向を追うように花が回るといわれたことから。ただしこの動きは生長に伴うものであるため、実際に太陽を追って動くのは生長が盛んな若い時期だけである。若いヒマワリの茎の上部の葉は太陽に正対になるように動き、朝には東を向いていたのが夕方には西を向く。日没後はまもなく起きあがり、夜明け前にはふたたび東に向く。この運動はつぼみを付ける頃まで続くが、つぼみが大きくなり花が開く素敵な言葉ですね."

main :: IO ()
main = do
  defaultMain
    [ bgroup
        "whichlang"
        [ bench "ascii_short" $ whnf WhichLang.whichLanguagePure asciiShort,
          bench "ascii_medium" $ whnf WhichLang.whichLanguagePure asciiMedium,
          bench "jp_short" $ whnf WhichLang.whichLanguagePure jpShort,
          bench "jp_medium" $ whnf WhichLang.whichLanguagePure jpMedium
        ]
    ]
