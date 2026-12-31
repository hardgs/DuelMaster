// GENERATED from 36562627.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(36562627, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "When a coin toss is performed, you can choose to redo the coin toss. (If the toss involved multiple coin flips, redo all of them.) You can only use the effect of \"Second Coin Toss\" once per turn.",
    operation: (g) => {
    },
  });
}, { name: "Second Coin Toss" });
