class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        seen = {}

        for i,num in enumerate(nums):
            #print(f"seen: {seen}")
            complement = target - num
            #print(f"complement: {complement}")
            if complement in seen:
                return [seen[complement],i]
            seen[num] = i # store element of list and corresponding index
        return [-1,-1] #no matching answers
