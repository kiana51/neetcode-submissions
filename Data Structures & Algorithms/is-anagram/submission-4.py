class Solution:
    def isAnagram(self, s: str, t: str) -> bool:
        if len(s) != len(t):
            return False
        sorted_s = "".join(sorted(s))
        #print(sorted_s)
        sorted_t = "".join(sorted(t))
        #print(sorted_t)

        for i, (c1, c2) in enumerate(zip(sorted_s, sorted_t)):
                if c1 != c2:
                    print(f"naur: {c1} & {c2}")
                    return False
             #   if c1 == c2:
                #   print(f"yay: {c1}")
        return True
    #Solution 1: o(nlogn + mlogm) time -> two sorted strings