;;;; kilohinta.asd -- compare grocery offers by price per kilo (EUR/kg).
;;;; Live calculator: https://kahvitarjous.com/kahvin-kilohinta/

(asdf:defsystem "kilohinta"
  :description "Compare grocery offers by price per kilo (EUR/kg): parse Finnish prices and pack weights, rank offers cheapest first."
  :author "Kahvi Tarjous <support@kahvitarjous.com>"
  :license "MIT"
  :homepage "https://kahvitarjous.com/kahvin-kilohinta/"
  :version "1.0.0"
  :components ((:file "kilohinta")))

(asdf:defsystem "kilohinta/tests"
  :depends-on ("kilohinta")
  :components ((:file "tests")))
