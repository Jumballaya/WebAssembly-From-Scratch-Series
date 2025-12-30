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

  memory: WebAssembly.Memory; // Memory exported from WAT
  get_message: () => number;
};

function logString(memory: WebAssembly.Memory, strPtr: number) {
  const mem = new DataView(memory.buffer);

  const len = mem.getInt32(strPtr, true);
  const ptr = mem.getInt32(strPtr + 4, true);

  const bytes = new Uint8Array(memory.buffer, ptr, len);
  const text = new TextDecoder("utf-8").decode(bytes);

  console.log(text);
}

async function main() {
  const { instance } = await WebAssembly.instantiateStreaming(
    fetch("wasm/test.wasm")
  );

  const testModule = instance.exports as TestModule;
  console.log(testModule.add32(11, 73));
  console.log(testModule.collided(0, 0, 10, 10, 5, 5, 10, 10) === 1);

  const strPtr = testModule.get_message();
  logString(testModule.memory, strPtr);
}
main();
