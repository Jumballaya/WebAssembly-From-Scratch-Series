(module
  (func $add32 (export "add32") (param $a i32) (param $b i32) (result i32)
    (local.get $a)
    (local.get $b)
    (i32.add)
    (return)
  )
)