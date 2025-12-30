type TestModule = {
  add32: (a: number, b: number) => number;
  collided: (
    aX: number,
    aY: number,
    aW: number,
    aH: number,
    bX: number,
    bY: number,
    bW: number,
    bH: number
  ) => number;

  sum_list: (ptr: number) => number;
};

async function main() {
  const { instance } = await WebAssembly.instantiateStreaming(
    fetch("wasm/test.wasm")
  );

  const testModule = instance.exports as TestModule;
  console.log(testModule.add32(11, 73));
  console.log(testModule.collided(0, 0, 10, 10, 5, 5, 10, 10) === 1);
  console.log(testModule.sum_list(0));
}
main();
