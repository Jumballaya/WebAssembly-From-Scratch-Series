(module
  (memory (export "memory") 1)

  (func $add32 (export "add32") (param $a i32) (param $b i32) (result i32)
    (local.get $a)
    (local.get $b)
    (i32.add)
    (return)
  )

  (func $collided (export "collided")
    (param $a_x f32) (param $a_y f32) (param $a_w f32) (param $a_h f32)
    (param $b_x f32) (param $b_y f32) (param $b_w f32) (param $b_h f32)
    (result i32)

    (local $x_overlap i32)
    (local $y_overlap i32)

    (local.set $x_overlap
      (i32.and
        (f32.lt (local.get $a_x) (f32.add (local.get $b_x) (local.get $b_w)))
        (f32.gt (f32.add (local.get $a_x) (local.get $a_w)) (local.get $b_x))
      )
    )
    (local.set $y_overlap
      (i32.and
        (f32.lt (local.get $a_y) (f32.add (local.get $b_y) (local.get $b_h)))
        (f32.gt (f32.add (local.get $a_y) (local.get $a_h)) (local.get $b_y))
      )
    )

    (i32.and (local.get $x_overlap) (local.get $y_overlap))
  )

  (data (i32.const 0)
    ;; node 1
    "\01\00\00\00" ;; value = 1
    "\08\00\00\00" ;; next = 8

    ;; node 2
    "\02\00\00\00" ;; value = 2
    "\00\00\00\00" ;; next = 0
  )

  (func $sum_list (export "sum_list") (param $head i32) (result i32)
    (local $sum i32)
    (local $curr i32)

    ;; sum = 0
    (local.set $sum (i32.const 0))

    ;; curr = head
    (local.set $curr (local.get $head))

    ;; do { ... } while(!(curr == 0))
    (block $exit
      (loop $loop

        ;; sum += curr.value
        (local.set $sum
          (i32.add
            (local.get $sum)
            (i32.load (local.get $curr))
          )
        )

        ;; curr = curr.next
        (local.set $curr
          (i32.load
            (i32.add
              (local.get $curr)
              (i32.const 4) ;; curr.next is curr with an offset of 4
            )
          )
        )

        ;; break if curr is 0 (no cycles)
        (br_if $exit (i32.eqz (local.get $curr)))

        (br $loop)
      )
    )

    (local.get $sum)
  )
)