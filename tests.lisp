;;;; tests.lisp -- plain-assert tests, no test framework needed.

(defpackage #:kilohinta/tests (:use #:cl #:kilohinta))
(in-package #:kilohinta/tests)

(assert (= 12.0d0 (price-per-kilo 6.00d0 500)))
(assert (< (abs (- 12.20d0 (price-per-kilo 5.49d0 450))) 0.001d0))
(assert (= 5.49d0 (parse-price "5,49 €")))
(assert (= 450.0d0 (parse-weight-grams "450 g")))
(assert (= 1000.0d0 (parse-weight-grams "1 kg")))
(let ((ranked (compare-offers
               (list (make-offer :name "Coffee A" :price 6.00d0 :grams 500)
                     (make-offer :name "Coffee B" :price 5.49d0 :grams 450)
                     (make-offer :name "Coffee C" :price 11.00d0 :grams 1000)))))
  (assert (equal '("Coffee C" "Coffee A" "Coffee B")
                 (mapcar #'offer-name ranked)))
  (assert (string= "12,20 €/kg"
                   (format-eur-per-kilo (offer-price-per-kilo (third ranked))))))
(format t "kilohinta: all tests passed~%")
