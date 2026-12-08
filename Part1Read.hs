module Main (main) where

import Person (Person, p1)
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main = do
  args <- getArgs
  file <- case args of
    [] -> pure "person.txt"
    [f] -> pure f
    _ -> die "Usage: Part1Read [file]"
  contents <- readFile file
  let p2 = read contents :: Person
  print p2
  putStrLn (if p2 == p1 then "p2 == p1" else "p2 /= p1")
