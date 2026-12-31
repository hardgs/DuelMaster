// GENERATED from 74289646.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74289646, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a card or effect is activated, even during the Damage Step (Quick Effect): You can roll a six-sided die, then apply the appropriate effect, depending on the Chain Link number of this effect.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2: This card gains ATK equal to the result x 500 until the end of this turn.", "3: Inflict damage to your opponent equal to the result x 500.", "4+: Destroy cards on the field up to the result."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "damagePer",
          who: "opponent",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          stat: "atk",
          mult: 500,
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Royal Rhino with Deceitful Dice" });
