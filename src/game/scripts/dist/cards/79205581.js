// GENERATED from 79205581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(79205581, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can send 1 card you control to the Graveyard, except this card, to end the Battle Phase.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "battle",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "battle",
        who: "me",
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Scrubbed Raid" });
