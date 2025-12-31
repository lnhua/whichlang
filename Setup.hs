import Data.Maybe
import Distribution.PackageDescription
import Distribution.Simple
import Distribution.Simple.LocalBuildInfo
import Distribution.Simple.Setup
import Distribution.Simple.UserHooks
import Distribution.Simple.Utils
import Distribution.Utils.Path (FileOrDir (Dir), Pkg, SymbolicPath, makeSymbolicPath)
import System.Directory

main :: IO ()
main = do
  defaultMainWithHooks
    simpleUserHooks
      { confHook = rustConfHook
      }

rustConfHook ::
  (GenericPackageDescription, HookedBuildInfo) ->
  ConfigFlags ->
  IO LocalBuildInfo
rustConfHook (description, buildInfo) flags = do
  rawSystemExit (fromFlag $ configVerbosity flags) Nothing "cargo" ["build", "--release"]
  localBuildInfo <- confHook simpleUserHooks (description, buildInfo) flags
  let packageDescription = localPkgDescr localBuildInfo
      lib = fromJust $ library packageDescription
      libBuildInfo' = libBuildInfo lib
  dir <- getCurrentDirectory
  return
    localBuildInfo
      { localPkgDescr =
          packageDescription
            { library =
                Just $
                  lib
                    { libBuildInfo =
                        libBuildInfo'
                          { extraLibDirs =
                              makeSymbolicPath (dir ++ "/target/release")
                                : makeSymbolicPath (dir ++ "/target/debug")
                                : extraLibDirs libBuildInfo'
                          }
                    }
            }
      }
