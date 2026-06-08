import {
  OverloadPass022C,
  overloadPass022Receiver as bar
} from './OVERLOAD_PASS_022_receiver_instance_method_priority_provider'

function main(): void {
  let c: OverloadPass022C = new OverloadPass022C()
  arktest.assertEQ(c.bar(), 'instance')
  arktest.assertEQ(bar(c), 'receiver')
}
