module Main (main) where

import Person (p1)
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main = do
  args <- getArgs
  file <- case args of
    [] -> pure "person.txt"
    [f] -> pure f
    _ -> die "Usage: Part1Write [file]"
  writeFile file (show p1 ++ "\n")
  putStrLn ("Written: " ++ file)
