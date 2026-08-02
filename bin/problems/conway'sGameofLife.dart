class GameOfLife {
  List<List<int>> _matrix;

  GameOfLife(this._matrix);

  List<List<int>> matrix() {
    return _matrix;
  }

  void tick() {
    int rows = _matrix.length;

    if (rows == 0) return;

    int cols = _matrix[0].length;

    List<List<int>> next =
    List.generate(rows, (_) => List.filled(cols, 0));

    for (int row = 0; row < rows; row++) {
      for (int col = 0; col < cols; col++) {
        int liveNeighbors = 0;

        for (int dr = -1; dr <= 1; dr++) {
          for (int dc = -1; dc <= 1; dc++) {
            if (dr == 0 && dc == 0) continue;

            int newRow = row + dr;
            int newCol = col + dc;

            if (newRow >= 0 &&
                newRow < rows &&
                newCol >= 0 &&
                newCol < cols) {
              liveNeighbors += _matrix[newRow][newCol];
            }
          }
        }

        if (_matrix[row][col] == 1) {
          if (liveNeighbors == 2 || liveNeighbors == 3) {
            next[row][col] = 1;
          }
        } else {
          if (liveNeighbors == 3) {
            next[row][col] = 1;
          }
        }
      }
    }

    _matrix = next;
  }
}