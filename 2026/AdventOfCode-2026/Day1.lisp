; Day 1 Advent of Code solution.
; The Objective today is to take a list of ids, find the 3 most common ones, and return their multiplied sum.


; Take the list of ids from the input.txt file, store as a list ;

; took a integer reading function online from Gemini, will probably adapt it a bit later on, make it a common imported lisp file/module, however that works;
(defun read-integers (filepath)
  (with-open-file (stream filepath :direction :input)
    (let ((*read-eval* nil)) ; Prevents arbitrary code execution
      (loop for num = (read stream nil :eof)
            until (eq num :eof)
              when (integerp num)
              collect num))))

(defvar *input* (read-integers "../inputs/Day1_Input.txt"))

; Find the 3 most common elements ;
; This can either be done by sort and going over and counting, though that is, at the very least, 2*O(n) or however that works
; Maybe I can use this as an excuse to try to determine what the notation would be for performance, before checking... 


; Multiply them together and print the result ;
