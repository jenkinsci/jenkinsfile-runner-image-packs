import pandas as pd
from sklearn.linear_model import LinearRegression


def test_model_learns_a_line():
    data = pd.DataFrame({"x": [0, 1, 2, 3], "y": [1, 3, 5, 7]})
    model = LinearRegression().fit(data[["x"]], data["y"])
    assert round(model.predict(pd.DataFrame({"x": [10]}))[0], 6) == 21
