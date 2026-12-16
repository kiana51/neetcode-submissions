class Solution:
    def isAnagram(self, s: str, t: str) -> bool:
        if len(s) != len(t):  #first check length matches
            return False
        s_dict = {}
        t_dict = {}
        for char in s:
    # Get the current count (defaulting to 0 if not found) and add 1
            s_dict[char] = s_dict.get(char, 0) + 1
        for char in t:
            t_dict[char] = t_dict.get(char, 0) + 1

        print(s_dict) 
        print(t_dict)
        are_equal = (s_dict == t_dict) #checks if char and freq matches
        print(are_equal)
        return are_equal
    #Solution 2: o(n+m) time -> two hash maps w/ frequencies