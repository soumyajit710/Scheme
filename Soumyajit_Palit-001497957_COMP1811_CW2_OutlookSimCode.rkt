;#################################################################################################
;# 
;#  COMP1811 - CW2 Outlook Simulator in Scheme                                                        
;#             REPL based program to manage all OutlookSim operations via command-line
;#
;#  Your full name:
;#  Partner A: Soumyajit Palit, SID 001497957                              
;#  Partner B: Jesus Antonio Da Trindade De Freitas, SID 001474838
;# 
;#################################################################################################

(require racket/trace)

;;Mailbox
(define mb   ;mailbox
  '(;ID From To Date Subject Tag Body Flag Read
    (0  Aniket1@gre.ac.uk    Yasmine8@gre.ac.uk   (11 1 2025) "Aniket s1"  tag0 (("Aniket Yasmine8." "Mail message urgent 1 11_234.")) #f #f)
    (1  Ehsan2@gre.ac.uk     Sanyaade7@gre.ac.uk  (22 2 2025) "Ehsan s1"   tag0 (("Ehsan Sanyaade7." "Message for review 1 22_568."))  #f #t)
    (2  Margarita3@gre.ac.uk Rafael6@gre.ac.uk    (3 3 2025)  "Marg. s1"   tag3 (("Margarita Rafael6." "Please check email 33+234." "Deadline 10/4/2025.")) #t #f)
    (3  Tuan4@gre.ac.uk      Mobolaji5@gre.ac.uk  (4 4 2025)  "Tuan s1"    tag1 (("Tuan Mobolaji5." "Mail body 1 41_234.")) #f #f)
    (4  Mobolaji5@gre.ac.uk  Tuan4@gre.ac.uk      (5 5 2025)  "Mobolajis1" tag3 (("Mobolaji Tuan4.") ()) #f #f)
    (5  Rafael6@gre.ac.uk    Valdimars@gre.ac.uk  (6 6 2025)  "Rafael s1 - urgent response required!"  tag1 (("Rafael Valdimars." "Mail message urgent 1 61_234.") ("Please respond by 10/6/205." "Concerning CW2")) #f #f)
    (6  Sanyaade7@gre.ac.uk  Ehsan2@gre.ac.uk     (7 7 2025)  "Sany. s1"   tag2 (("Sanyaade Ehsan2.")) #t #f)
    (7  Yasmine8@gre.ac.uk   Aniket1@gre.ac.uk    (8 8 2025)  "Yasmines1: response needed by 12/3/2026."  tag2 (("YasmineAniket1.") ("This is a confidential message Re email sent 1/8/2025:" "can you provide the missing documentation." "Your signature is required for doc2 and doc5.") ("Please forward all the documentation by 12/3/26 at the latest." "Doc2 and doc ahouls be password protected.")) #f #t)
    (8  Aniket1@gre.ac.uk    Ehsan2@gre.ac.uk     (11 1 2025) "Anikets2"   tag3 (("Aniket Ehsan2." "SECOND REMINDER") ("re email sent 1/1/2025:" "review request for SI1529873." "Please provide a summary review by 12/1/2025.") ("Reviews should use the RD6 form and sent qr45@gre.ac.uk on completion." "Your comments will be shared with the authors.")) #t #t)
    (9  Aniket1@gre.ac.uk    Margarita3@gre.ac.uk (4 4 2025)  "Aniket s3"  tag1 (("Aniket Margarita3.") ("Mail body 3 41_234.")) #f #f)
    (10 Ehsan2@gre.ac.uk     Moeen9@gre.ac.uk     (4 4 2025)  "Ehsan s2"   tag1 (("Ehsan Moeen9.") ("1st reminder." "Mail body 2 68! 754.") ()) #f #f)
    )
  )
; Replace the value at a given position (list index) with the new value in the given email list
; (replace-value 4 "New subject" (get-email 0 mb))
(define (replace-value pos new-val e-lst)
  (cond
    [(null? e-lst) '()]                       
    [(= pos 0) (cons new-val (cdr e-lst))]    
    [else (cons (car e-lst) (replace-value (- pos 1) new-val (cdr e-lst)))] ))

; replaces an enire existing email in the given mailbox
(define (replace-email old new mb-lst)
  (cond [(null? mb-lst) mb-lst]
        [(equal? (car mb-lst) old) (cons new (cdr mb-lst))]
        [else (cons (car mb-lst) (replace-email old new (cdr mb-lst)))] ))
;Helper function: replaces the value at a specific index in a list, "SOUMYAJIT"
  ;lst: the list to modify
  ;ind: the position in the list to replace
  ;new-val: the new value to insert at that position
  (define (re-pl lst ind new-val)
    (if (null? lst) 
        '();If the list is empty, return an empty list
        (if (zero? ind)
            (cons new-val (cdr lst));; If the index is 0, replace the first element with new-val
            (cons (car lst) (re-pl (cdr lst) (- ind 1) new-val))
            ;Otherwise, keep current element and continue, recursively with the rest
        )))
;; PARTNER A
;; FA1
(define (get-email id mb-lst)
  (if (null? mb-lst) 
      #f;Mailbox is empty or ID not found
      (if (equal? id (car (car mb-lst)));Check if current email ID matches
          (car mb-lst);Return the matching email
          (get-email id (cdr mb-lst))) ;Recursively search remaining emails
      )) 
  
;; FA2
(define (del-email id mb-lst)
  (if (null? mb-lst)
      '();If empty, return empty list
      (if (equal? id (car (car mb-lst)));Check if IDs match
          (re-pl (car mb-lst) 5 "bin")
          ;If found, replace the Tag field (index 5) with "bin", to mark the email as deleted
          (del-email id (cdr mb-lst)))));Otherwise continue searching in the rest
  
;; FA3
(define (filter-frm frm mb-lst)
  (if (null? mb-lst)
      '();If empty, return an empty list
      ;(car (cdr (car mb-lst))): extracts the From field
      (if (equal? frm (car (cdr (car mb-lst))));Match frm with Sender
          (car mb-lst);include this email in result
          (filter-frm frm (cdr mb-lst)))));skip this email and continue searching the rest
  
;; FA4
(define (sort-by-frm mb-lst) ;sort by sender in accending order
  ;Helper function that inserts an email into the correct
  ;position in an already sorted list.
  ;e-lst: the email to insert
  ;sort-lst: the sorted list of emails
  (define (inst-frm e-lst sort-lst)
    (if (null? sort-lst)
        (list e-lst); Insert into empty list
        ;(car (cdr e-lst)) extracts the From field of the email
        (if (symbol<? (car (cdr e-lst)) (car (cdr (car sort-lst)))) ;Compare two symbols alphabetically
            (cons e-lst sort-lst);Insert before current element
            (cons (car sort-lst) (inst-frm e-lst (cdr sort-lst))))));Recurse through list
  (if (null? mb-lst)
      '();Empty mailbox
      (inst-frm (car mb-lst) (sort-by-frm (cdr mb-lst))))) ;Sort rest then insert first email
     
;; FA5
;This function encrypts the body of an email with a given ID, as per the old simulation system
(define (encrypt id mb-lst)
  ;Converts a single character according to the encryption rules
  (define (convert-char ch)
    (cond
      [(char=? ch #\space) " "];Keep spaces unchanged
      [(char=? ch #\.) "."];Keep full stops unchanged
      [(char-alphabetic? ch) (number->string(- (char->integer (char-downcase ch)) 96))]
      ;char-downcase ch : converts A to a
      ;char->integer : gets ASCII value
      ;(- ... 96) : converts letter to position (a=1, b=2...)
      ;number->string : converts number to string
      [(char-numeric? ch) (string (integer->char (+ 96 (- (char->integer ch) 48))))]
      ;char->integer ch : gets ASCII value
      ;(- ... 48): converts digit character to number
      ;(+ 96 ...): converts number to letter ASCII
      ;integer->char : converts ASCII to character
      [else (string ch)])) ;Keep character unchanged
  
  (define body ;; Extract the body of the email with the given ID
    (car (car (cdr (cdr (cdr (cdr (cdr (cdr (get-email id mb-lst))))))))))
  
  (define (encrypt-str str)
    ;string->list str: convert the string into a list of characters
    ;map convert-char: apply convert-char to each character (map applies a function to each element of a list)
    ;apply string-append: spreads that list into individual arguments for string-append (map returns a list of strings)
    (apply string-append (map convert-char (string->list str))))
  
  (define (encrypt-body enc-lst) ;; Recursively encrypts all sentences in the body list
    (if (null? enc-lst)
        '()
        (cons (encrypt-str (car enc-lst)) (encrypt-body (cdr enc-lst)))))

  (if (null? mb-lst);Search the mailbox for the email with the given ID
      '()
      (if (equal? id (car (car mb-lst)))
          ;If the email ID matches replace the body with the encrypted body and change the tag to 'conf
          (cons
           (re-pl
            (re-pl (car mb-lst) 6 (encrypt-body body))
            5 'conf) (cdr mb-lst))
          (cons (car mb-lst)(encrypt id (cdr mb-lst))))));Otherwise continue searching in the rest

;; PARTNER B
;; FB1
(define (mark id type mb-lst)
  (if (null? mb-lst) ;if the mailbox list is empty, then return an empty list
      '()
      (cons ;build a list
       (if (equal? (car (car mb-lst)) id) ;if the ID field is equal to the input ID
           (cond
            [(equal? type 'read) (replace-value 8 #t (car mb-lst))] ;if type is equal to either the symbol read or flag, replace read or flag field to #t 
            [(equal? type 'flag) (replace-value 7 #t (car mb-lst))]
            [else (car mb-lst)]) ;Otherwise return the email without being modified 
            (car mb-lst)) ;If the input ID doesn't match any of the numbers in the ID field, keep the email as it is. 
      (mark id type (cdr mb-lst))))) ;Process the whole mailbox list in the same way.

;; FB2
(define (mv-email id tag mb-lst)
  (if (null? mb-lst) ;if the mailbox list is empty, show an empty list
      '()
      (cons ;Build a list
       (if (equal? (car (car mb-lst)) id) ;if the ID field is equal to the input ID.
                 (replace-value 5 'f (car mb-lst)) ;Replace field 5 (tag field) with the symbol f, simulating a email being moved.
                 (car mb-lst)) ;Otherwise return the mail without being modified.
       (mv-email id tag (cdr mb-lst))) ;Process the whole mailbox list in the same way
                 ))
    
;; FB3
(define (find-by-date date mb-lst)
  (filter (λ (email-lst) ;filter is used to extract data based on specific condition.
            (equal? date (cadddr email-lst))) ;if input date is equal to the fourth field (date field)
            mb-lst)) ;return the mailbox list with emails that have the same date as input date. 
  
;; FB4
(define (sort-by-to mb-lst) ; sort by recipient in decending order
  (define (insert email str-lst) ;a helper procedure is used to take an email and insert it in the right position in the sorted list. 
    (cond
      [(null? str-lst) (list email)] ;if empty, return email as only element
      [(symbol<? (list-ref (car str-lst) 2) 
                 (list-ref email 2))
       (cons email str-lst)] ;if the first email in the sorted list is smaller than the To field for the new email, then the new email has to come before it
      [else
       (cons (car str-lst) 
             (insert email (cdr str-lst)))])) ;if new email first, keep it and insert recursion

  (if (null? mb-lst) ;if the mailbox list is empty, show an empty list
      '()
      (insert (car mb-lst) 
              (sort-by-to (cdr mb-lst))))) ;Otherwise, do recursive sort and insert email in correct position 
  
;; FB5
(define (add-stats bdy) 
  (let ([s (apply + (map length bdy))] [p (length bdy)]) ;let-bound variables counting paragraphs and sentences
    (cons ;Creates the main list
     (list 'Stats ;Creates a list
           (list "P count:" p) 
           (list "S count:" s)) ; Inner lists are created to hold the count. 
     bdy))) ;Display the body in the main list.

;; Partners A&B
;; FA&FB7 
(define (add-email frm to date subject tag body mb-lst)
  ;Generates a unique ID for the new email based on the last ID in the mailbox
  (define (new-id mb-lst) 
    (if (null? mb-lst)
        0 ;If mailbox empty, ID 0
        (if (null? (cdr mb-lst))
            (+ 1 (car (car mb-lst)));Last email, assign new ID = last email's ID + 1
            (new-id (cdr mb-lst)))));Otherwise, continue checking the rest

  (define (pro-body tag bdy);Process the email body based on the tag
    (cond
      [(equal? tag 'conf) (encrypt bdy)];Encrypt confidential emails
      [(equal? tag 'prsnl) (sort-by-to mb-lst)];Process personal emails
      [else body]));Otherwise, leave unchanged
  
    (define (new-email);Construct new email as a list, while marked #f for "Flag" & "Read"
     (list (new-id mb-lst) frm to date subject tag (pro-body tag body) #f #f))
  
    ;;Append new email to mailbox
    (append mb-lst (list (new-email))))



;;
;;You should include code to execute each of your functions below.
;; Examples:
'A1
(get-email 1 mb)
'A2
(del-email 1 mb)
'A3
(filter-frm 'Yasmine8@gre.ac.uk mb)
'A4
(sort-by-frm mb)
'A5
(encrypt 1 mb)
'B1
(mark 1 'flag mb)
'B2
(mv-email 1 'inbox mb)
'B3
(find-by-date '(3 3 2025) mb)
'B4
(sort-by-to mb)
'B5
(add-stats '(("Body 6")("Sany Ehsan2.")))

'A&B6
(add-email 'Kim9@gre.ac.uk 'Zia10@gre.ac.uk '(10 2 2026) "Reminder 1!" 'inbox '(("Body msg new.")("Sam." "Zia." "Confirmed meeting")("Teams link to follow")) mb)
