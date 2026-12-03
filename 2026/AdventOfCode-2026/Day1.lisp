; Day 1 Advent of Code solution.
; The Objective today is to take a list of ids, find the 3 most common ones, and return their multiplied sum.


; Take the list of ids from the input.txt file, store as a list

; took a integer reading function online from Gemini, will probably adapt it a bit later on, make it a common imported lisp file/module, however that works;
(defun read-integers (filepath)
  (with-open-file (stream filepath :direction :input)
    (let ((*read-eval* nil)) ; Prevents arbitrary code execution
      (loop for num = (read stream nil :eof)
            until (eq num :eof)
              when (integerp num)
              collect num))))

(defvar *input* (read-integers "../inputs/Day1_Input.txt"))

; Find the 3 most common elements

(defparameter *counts-dict* (make-hash-table))

; loop over the list, gather entries and increase a count for each one in a hash ;
(loop for n in *input* 
  do (incf (gethash n *counts-dict* 0))
)

; probably not very optimal, but was fun to figure out. learnd that incf can operate directly on gethash, and gethash can preset a default value if the key doesn't exist.

; Get the 3 highest counts and the associated keys (not a good method, too complex. write out pseudo code first ?)
; code non functional ;
; (loop for v being the hash-values of *counts-dict* 
;   using (hash-key id-of-object)
;     with max-val = nil
;     with second-max = nil
;     with third-max = nil
;     do (cond ((or (null max-val) (> v max-val))
;           (setf max-val v)))
;       (cond ((or (null second-max) (< max-val second-max))
;           (setf second-max max-val)))
;       (cond ((or (null third-max) (< second-max third-max))
;             (setf third-max second-max)
;       ))
;     finally (return (list (getf max-val *counts-dict* ) (getf second-max *counts-dict* ) (getf third-max *counts-dict* ))))

; better solution: use the id:counts dic by reversing it into a count: (list ids) dict, then collect 3 ids from that by taking the highest key, getting ids, then taking the next highest id if there are not 3 total ids, etc..

(defparameter *ids-with-highest-count* (make-hash-table))
; create the (count: list of ids with that count) hash;
(loop for v being the hash-values of *counts-dict*
  using (hash-key id)
    do (push id (gethash v *ids-with-highest-count* (make-list 0)))
)


; process it to get 3 highest counts ;

; Asked the AI about it, it gave me this non-functional thing. used is as inspiration to write my own version
; (defun top-3-keys (hash-table)
;   (let* ((keys (loop for k being the hash-keys of hash-table collect k))
;          (sorted (sort keys #'> :key (lambda (k) (gethash k hash-table)))))
;     (subseq sorted 0 (min 3 (length sorted)))))

; sort the counted keys ;
(defparameter *sorted* (sort (copy-list (loop for k being the hash-keys of *ids-with-highest-count* collect k)) #'<))

; PART 1: 3 Highest Counts  (ids multiplied together)

; Get the 3 highest counts ; 
(defparameter *highest-counts* (subseq *sorted* (- (length *sorted*) 3) (length *sorted*)))

; now I need to use these top 3 keys to get exactly 3 ids, as many as possible from the highest count, then going down the list... ;
(defparameter *multiply-together* (make-list 0))

(loop for v in (reverse *highest-counts*)
  with needed = 3
  do (push (gethash v *ids-with-highest-count*) *multiply-together*)
     (decf needed (length (gethash v *ids-with-highest-count*)))
     (when (<= needed 0) (return))
)

; Multiply them together and print the result
(print (reduce #'* (apply #'append *multiply-together*)))



; PART 2: Three lowest counts (ids multiplied together)

(defparameter *lowest-counts* (subseq (reverse *sorted*) (- (length *sorted*) 3) (length *sorted*)))

(defparameter *multiply-together-2* (make-list 0))

(loop for v in (reverse *lowest-counts*)
  with needed = 3
  do (push (gethash v *ids-with-highest-count*) *multiply-together-2*)
     (decf needed (length (gethash v *ids-with-highest-count*)))
     (when (<= needed 0) (return))
)

(print (reduce #'* (apply #'append *multiply-together-2*)))

; Ig nores the potential edge case of more than 3 having the same counts values, but wasn't an issue in this exercise, script results scored 2 stars. Huzzah !
