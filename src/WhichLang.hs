module WhichLang where

import Data.Text (Text)
import qualified Data.Text.Foreign as TF
import System.IO.Unsafe (unsafePerformIO)
import WhichlangFFI

whichLanguage :: Text -> IO Text
whichLanguage text = do
  TF.withCString text $ \cText -> do
    result <- which_language cText
    TF.peekCString result

whichLanguagePure :: Text -> Text
whichLanguagePure text = unsafePerformIO (whichLanguage text)
