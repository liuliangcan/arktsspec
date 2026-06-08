// Expected runtime:
// 1
// 2
// 3
function getDoubles(): double[] {
  return [1, 2, 3]
}
let arr = getDoubles()
for (let i = 0; i < arr.length; i++) {
  console.info(`${arr[i]}`)
}
