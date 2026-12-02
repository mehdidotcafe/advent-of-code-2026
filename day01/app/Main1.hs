import qualified Data.List as L (sortOn, group, sort)

parse = map (read :: String -> Int) . lines

solve = product . map (head) . take 3 . reverse . L.sortOn (length) . L.group . L.sort 

main = getContents >>= print . solve . parse 
