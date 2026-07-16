import { StaticBlockLinkExport } from "../modules/static_block_link_export"

function main(): void {
  arktest.assertEQ(StaticBlockLinkExport.getValue(), 88)
}
