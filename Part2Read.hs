module Main (main) where

import Data.Char (isSpace)
import Data.List (dropWhileEnd)
import Data.Maybe (mapMaybe)
import Person (Person (..), p1)
import System.Environment (getArgs)
import System.Exit (die)
import Text.Read (readEither)

main :: IO ()
main = do
  args <- getArgs
  file <- case args of
    [] -> pure "person_kv.txt"
    [f] -> pure f
    _ -> die "Usage: Part2Read [file]"
  contents <- readFile file
  let kvs = mapMaybe parseLine (lines contents)
  p2 <- either die pure (readPerson kvs)
  print p2
  putStrLn (if p2 == p1 then "p2 == p1" else "p2 /= p1")

parseLine :: String -> Maybe (String, String)
parseLine line = case break (== '=') line of
  (key, '=':value) -> Just (trim key, trim value)
  _ -> Nothing

trim :: String -> String
trim = dropWhile isSpace . dropWhileEnd isSpace

readPerson :: [(String, String)] -> Either String Person
readPerson kvs = do
  n <- readField "name"
  a <- readField "age"
  w <- readField "weight"
  pure Person { name = n, age = a, weight = w }
  where
    readField key = case lookup key kvs of
      Nothing -> Left ("Missing field: " ++ key)
      Just raw -> case readEither raw of
        Left _ -> Left ("Cannot parse field " ++ key ++ ": " ++ raw)
        Right v -> Right v
