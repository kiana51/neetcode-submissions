class Solution:
    def hasDuplicate(self, nums: List[int]) -> bool:
# create dict /hash map to store seen numbers from array
        seen = {}
        for i in nums: # get values of arrays only
            if i in seen: 
                return True # return true if value appears in dict
            seen[i] = True # store arr values in dict using key-value pair
        return False # if exited out of loop and not returning true, return false

# Solution 3: Hash Map o(1) lookup