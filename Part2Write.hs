module Main (main) where

import Person (Person (..), p1)
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main = do
  args <- getArgs
  file <- case args of
    [] -> pure "person_kv.txt"
    [f] -> pure f
    _ -> die "Usage: Part2Write [file]"
  writeFile file $ unlines
    [ "name = " ++ show (name p1),
      "age = " ++ show (age p1),
      "weight = " ++ show (weight p1) ]
  putStrLn ("Written: " ++ file)
