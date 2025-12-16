type TestModule = {
  add32: (a: number, b: number) => number;
};

async function main() {
  const { instance } = await WebAssembly.instantiateStreaming(
    fetch("wasm/test.wasm")
  );

  const testModule = instance.exports as TestModule;
  console.log(testModule.add32(11, 73));
}
main();
