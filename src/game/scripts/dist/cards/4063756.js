// GENERATED from 4063756.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4063756, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Gains these effects based on the number of monsters it points to.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: Once per turn, during your Main Phase: You can negate the effects of all fac", "2+: Unaffected by your opponent's activated effects.", "3: Once per opponent's turn (Quick Effect): You can banish this card, also all c"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "negated_effects",
          dur: "end_turn",
        });
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "atk",
          factor: 2,
          dur: "end_turn",
        });
      }
      if ((opt === 3)) {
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
      }
    },
  });
}, { name: "Mediclius the Extraordinary Power Patron" });
