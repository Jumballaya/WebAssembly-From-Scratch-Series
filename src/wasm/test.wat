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


  (data (i32.const 0) "Hello from WASM!\n") 
  (data (i32.const 32)
    "\11\00\00\00" ;; len = 17
    "\00\00\00\00" ;; ptr = 0
  )

  (func $get_message (export "get_message") (result i32)
    (i32.const 32) ;; pointer to string struct
  )


)