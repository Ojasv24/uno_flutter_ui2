def maxScore(grid) -> int:
    m = len(grid)
    n = len(grid[0])

    newMat = [[0] * n for _ in range(m)]

    newMat[m - 1][n - 1] = grid[m - 1][n - 1]

    for j in range(n - 2, -1, -1):
        newMat[m - 1][j] = max(newMat[m - 1][j + 1], grid[m - 1][j])

    for i in range(m - 2, -1, -1):
        newMat[i][n - 1] = max(newMat[i + 1][n - 1], grid[i][n - 1])

    for i in range(m - 2, -1, -1):
        for j in range(n - 2, -1, -1):
            newMat[i][j] = max(grid[i][j], max(newMat[i + 1][j], newMat[i][j + 1]))

    ans = float('-inf')
    for i in range(m):
        for j in range(n):
            if j + 1 < n:
                ans = max(ans, newMat[i][j + 1] - grid[i][j])
            if i + 1 < m:
                ans = max(ans, newMat[i + 1][j] - grid[i][j])

    return ans

grid = [[9,5,7,3],[8,9,6,1],[6,7,14,3],[2,5,3,1]]
maxScore(grid)