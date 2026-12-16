class Solution:
    def search(self, nums: List[int], target: int) -> int:
        left = 0
        right = len(nums)-1
        while left <= right:
            mid = left+(right-left)//2
            #print(f"midindex:{mid}")
            #print(f"mid:{nums[mid]}")
            if nums[mid] == target: # edge case quickest time
                #print(f"midindex:{mid}")
                return mid
            elif nums[mid]< target:
                left = mid + 1
                #print(f"left:{left}")
            else:
                right = mid - 1
                #print(right)
        return -1
        