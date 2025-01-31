# psummary twonum

    Code
      eval(call("twonum", list(A)))
    Output
             [,1]
      mc 0.500000
      ef 1.982415

---

    Code
      psummary(A, s = c("mc", "ef"))
    Output
                A
      mc 0.500000
      ef 1.982415

---

    Code
      eval(call("twonum", list(A, B)))
    Output
             [,1]     [,2]
      mc 0.500000 0.490000
      ef 1.982415 1.732188

---

    Code
      psummary(A, B, s = c("mc", "ef"))
    Output
                A        B
      mc 0.500000 0.490000
      ef 1.982415 1.732188

---

    Code
      eval(call("twonum", list(C, D, A, B)))
    Output
             [,1]     [,2]     [,3]     [,4]
      mc 0.510000 0.500000 0.500000 0.490000
      ef 1.846616 1.858005 1.982415 1.732188

---

    Code
      psummary(C, D, A, B, s = c("mc", "ef"))
    Output
                C        D        A        B
      mc 0.510000 0.500000 0.500000 0.490000
      ef 1.846616 1.858005 1.982415 1.732188

# psummary fournum

    Code
      eval(call("fournum", list(A)))
    Output
                   [,1]
      fif    0.06468877
      median 0.46452515
      mean   0.48177616
      nfi    0.92088179

---

    Code
      psummary(A, s = c("fif", "median", "mean", "nfi"))
    Output
                      A
      fif    0.06468877
      median 0.46452515
      mean   0.48177616
      nfi    0.92088179

---

    Code
      eval(call("fournum", list(A, B)))
    Output
                   [,1]        [,2]
      fif    0.06468877 0.006021301
      median 0.46452515 0.055881535
      mean   0.48177616 0.054266195
      nfi    0.92088179 0.096797311

---

    Code
      psummary(A, B, s = c("fif", "median", "mean", "nfi"))
    Output
                      A           B
      fif    0.06468877 0.006021301
      median 0.46452515 0.055881535
      mean   0.48177616 0.054266195
      nfi    0.92088179 0.096797311

---

    Code
      eval(call("fournum", list(C, D, A, B)))
    Output
                    [,1]         [,2]       [,3]        [,4]
      fif    0.001118033 6.519823e-05 0.06468877 0.006021301
      median 0.004920011 5.073954e-04 0.46452515 0.055881535
      mean   0.005047026 5.089253e-04 0.48177616 0.054266195
      nfi    0.009085369 9.427431e-04 0.92088179 0.096797311

---

    Code
      psummary(C, D, A, B, s = c("fif", "median", "mean", "nfi"))
    Output
                       C            D          A           B
      fif    0.001118033 6.519823e-05 0.06468877 0.006021301
      median 0.004920011 5.073954e-04 0.46452515 0.055881535
      mean   0.005047026 5.089253e-04 0.48177616 0.054266195
      nfi    0.009085369 9.427431e-04 0.92088179 0.096797311

