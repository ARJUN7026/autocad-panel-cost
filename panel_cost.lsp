;; Estimate rectangular panel material area, volume, and cost.
(defun c:PANELCALC (/ w h thick rate area vol cost)
  (setq w (getreal "\nPanel width: "))
  (if (and w (> w 0.0)) (setq h (getreal "\nPanel height: ")))
  (if (and h (> h 0.0)) (setq thick (getreal "\nThickness: ")))
  (if (and thick (> thick 0.0)) (setq rate (getreal "\nCost per cubic drawing-unit: ")))
  (if (and w h thick rate (> w 0.0) (> h 0.0) (> thick 0.0) (>= rate 0.0))
    (progn
      (setq area (* w h) vol (* area thick) cost (* vol rate))
      (princ (strcat "\nFace area=" (rtos area 2 3) " Volume=" (rtos vol 2 3)
        " Estimated material cost=" (rtos cost 2 2)))
    ) (princ "\nEnter positive dimensions and a non-negative unit cost."))
  (princ))
(princ "\nLoaded PANELCALC. Type PANELCALC to estimate panel quantities.") (princ)
