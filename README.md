# Sports_events_model
The Economic Effects of Sport Events on Host Countries
# Jupyter + R Setup Guide

This guide explains how to install **Jupyter Notebook / JupyterLab** and run **R files** using the **R kernel (IRkernel)**.

---

## 📦 Requirements

Make sure the following are installed:

* Python (recommended ≥ 3.8)
* R (latest version recommended)
* pip (Python package manager)

---

# 1️⃣ Install Jupyter

Install **JupyterLab** (recommended):

```bash
pip install jupyterlab
```

Or install classic Jupyter Notebook:

```bash
pip install notebook
```

Launch JupyterLab:

```bash
jupyter lab
```

Launch Notebook:

```bash
jupyter notebook
```

Jupyter will open in your browser automatically.
Installation via `pip` is the official recommended method.
(Source: https://jupyter.org/install)

---

# 2️⃣ Install R Kernel for Jupyter

To run R inside Jupyter, install **IRkernel**.

Open R console and run:

```r
install.packages("IRkernel")
IRkernel::installspec()
```

This registers R as a kernel inside Jupyter.

---

# 3️⃣ Verify R Kernel Installation

Run:

```bash
jupyter kernelspec list
```

You should see:

```
ir
```

This confirms the R kernel is available.

---

# 4️⃣ Run R in Jupyter Notebook

Start Jupyter:

```bash
jupyter notebook
```

Then:

```
New → R
```

Now you can run R code inside notebooks.

Example:

```r
x <- c(1,2,3,4)
mean(x)
```

---

# 5️⃣ Run Existing R Script (.R file)

Option 1 — Convert script into notebook

Inside Jupyter:

```
File → Open → upload .R file
```

Then execute manually.

Option 2 — Run from terminal

```bash
Rscript filename.R
```

Option 3 — Run using Jupyter console

```bash
jupyter console --kernel=ir
```

---

# 6️⃣ (Optional) Install Multiple R Versions

Example:

```r
IRkernel::installspec(name = "ir42", displayname = "R 4.2")
```

This allows switching between versions inside Jupyter.

---

# 7️⃣ Troubleshooting

If R kernel does not appear:

Restart Jupyter:

```bash
jupyter notebook stop
jupyter notebook
```

Or reinstall kernel:

```r
IRkernel::installspec()
```

---

# 📚 References

* https://jupyter.org/install
* https://github.com/IRkernel/IRkernel
* https://docs.jupyter.org/en/stable/install.html

---

