// GENERATED from 87911394.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87911394, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step. If this card has a \"Utopia\" monster as an Xyz Material, it gains this effect.\n● When this card declares an attack on a face-up monster your opponent controls: You can detach 1 Xyz Material from",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Number C39: Utopia Ray Victory" });
