;;;; kilohinta.lisp -- compare grocery offers by price per kilo (EUR/kg).
;;;;
;;;; Pack sizes differ (450 g vs 500 g coffee bags are the classic Finnish
;;;; example), so shelf price alone does not say which offer is cheaper.
;;;; Live calculator: https://kahvitarjous.com/kahvin-kilohinta/

(defpackage #:kilohinta
  (:use #:cl)
  (:export #:parse-price #:parse-weight-grams #:price-per-kilo
           #:make-offer #:offer-name #:offer-price #:offer-grams
           #:offer-price-per-kilo #:compare-offers #:format-eur-per-kilo))

(in-package #:kilohinta)

(defstruct offer
  "A grocery offer: NAME, shelf PRICE in euros, pack weight GRAMS."
  name price grams)

(defun %clean-number (text)
  (let ((cleaned (remove #\Space
                         (remove #€
                                 (substitute #\. #\, (string-trim " " text))))))
    (with-input-from-string (in cleaned)
      (let ((value (read in)))
        (unless (realp value)
          (error "Not a number: ~A" text))
        (coerce value 'double-float)))))

(defun parse-price (text)
  "Parse a Finnish shelf price like \"5,49 EUR\" or \"6.00\" to euros."
  (let ((value (%clean-number
                (let ((pos (search "EUR" text)))
                  (if pos (subseq text 0 pos) text)))))
    (when (minusp value) (error "Price must not be negative."))
    value))

(defun parse-weight-grams (text)
  "Parse a pack weight like \"500 g\", \"1 kg\" or \"0,45 kg\" to grams."
  (let* ((lower (string-downcase (string-trim " " text)))
         (grams (cond ((and (>= (length lower) 2)
                            (string= "kg" lower :start2 (- (length lower) 2)))
                       (* 1000.0d0 (%clean-number (subseq lower 0 (- (length lower) 2)))))
                      ((and (plusp (length lower))
                            (char= #\g (char lower (1- (length lower)))))
                       (%clean-number (subseq lower 0 (1- (length lower)))))
                      (t (%clean-number lower)))))
    (when (<= grams 0) (error "Weight must be positive."))
    grams))

(defun price-per-kilo (price grams)
  "EUR per kilogram for a pack PRICE and weight GRAMS."
  (when (minusp price) (error "Price must not be negative."))
  (when (<= grams 0) (error "Weight must be positive."))
  (/ price (/ grams 1000.0d0)))

(defun offer-price-per-kilo (offer)
  "EUR per kilogram of OFFER."
  (price-per-kilo (offer-price offer) (offer-grams offer)))

(defun compare-offers (offers)
  "Return OFFERS sorted cheapest EUR/kg first."
  (sort (copy-list offers) #'< :key #'offer-price-per-kilo))

(defun format-eur-per-kilo (value)
  "Format VALUE Finnish style, e.g. \"12,20 EUR/kg\" (decimal comma)."
  (format nil "~A €/kg"
          (substitute #\, #\. (format nil "~,2F" value))))
