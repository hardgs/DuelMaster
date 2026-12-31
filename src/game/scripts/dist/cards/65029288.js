// GENERATED from 65029288.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(65029288, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card was Fusion Summoned with \"Polymerization\", it is unaffected by other cards' effects.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    mandatory: true,
    description: "When this card declares an attack: All monsters you currently control gain 300 ATK until the end of the Battle Phase.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 300,
        dur: "end_turn",
      });
    },
  });
}, { name: "Performapal Odd-Eyes Metal Claw" });
