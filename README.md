# kilohinta (Common Lisp)

Compare grocery offers by price per kilo (kilohinta, EUR/kg). Pack sizes differ (450 g vs 500 g coffee bags are the classic Finnish example), so the shelf price alone does not tell you which offer is cheaper.

```lisp
(ql:quickload :kilohinta)

(let ((ranked (kilohinta:compare-offers
               (list (kilohinta:make-offer :name "Coffee A" :price 6.00d0 :grams 500)
                     (kilohinta:make-offer :name "Coffee B"
                                           :price (kilohinta:parse-price "5,49")
                                           :grams (kilohinta:parse-weight-grams "450 g"))
                     (kilohinta:make-offer :name "Coffee C" :price 11.00d0 :grams 1000)))))
  (dolist (offer ranked)
    (format t "~A: ~A~%" (kilohinta:offer-name offer)
            (kilohinta:format-eur-per-kilo (kilohinta:offer-price-per-kilo offer)))))
;; Coffee C: 11,00 €/kg
;; Coffee A: 12,00 €/kg
;; Coffee B: 12,20 €/kg
```

Portable Common Lisp, no dependencies beyond ASDF. Tests: `tests.lisp` (plain asserts, load after the system).

Live calculator: [Kahvi Tarjous kilohintalaskuri](https://kahvitarjous.com/kahvin-kilohinta/)

Maintainer: Kahvi Tarjous <support@kahvitarjous.com>. MIT license.
