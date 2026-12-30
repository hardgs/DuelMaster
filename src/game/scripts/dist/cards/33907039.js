// GENERATED from 33907039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(33907039, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Add 1 monster with 0 ATK from your Deck to your hand, but halve your LP.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "halveLp",
        who: "me",
      });
    },
  });
}, { name: "Piri Reis Map" });
