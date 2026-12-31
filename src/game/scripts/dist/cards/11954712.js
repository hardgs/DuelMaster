// GENERATED from 11954712.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11954712, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props: ["piercing"],
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "At the end of the Battle Phase, if this card inflicted Battle Damage to your opponent: Banish this card until your next Standby Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Flyfang" });
