function main(): void {
  let int1: int = 42
  let int2: int = 0
  let int3: int = -100
  arktest.assertTrue(int1 == 42 && int2 == 0 && int3 == -100)
  let float1: float = 3.14f
  let float2: number = 2.5e10
  let float3: double = 1.5e-3
  arktest.assertTrue(float1 > 3.0f)
  arktest.assertTrue(float2 > 0)
  arktest.assertTrue(float3 > 0)
  let hex: int = 0xFF
  arktest.assertTrue(hex == 255)
  let bin: int = 0b1010
  arktest.assertTrue(bin == 10)
  let oct: int = 0o755
  arktest.assertTrue(oct == 493)
}
