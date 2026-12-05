{-# OPTIONS_GHC -Wno-incomplete-patterns #-}

module Puzzle1
    ( puzzle1
    ) where

import Util
import Data.List (sort, group, sortOn)
import Data.Maybe (mapMaybe)

puzzle1 :: Int -> Solution Int
puzzle1 1 = product . take 3 . reverse . mapMaybe safeHead . sortOn length . group . sort . parse
puzzle1 2 = product . take 3 . mapMaybe safeHead . sortOn length . group . sort . parse

parse :: [String] -> [Int]
parse = map read

