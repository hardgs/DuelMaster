// GENERATED from 38265153.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(38265153, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control \"Jinzo\": Target 1 card on the field; destroy it, then, if it was a Trap, you can apply 1 of these effects.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Negate the effects of 1 face-up card on the field until the end of this turn.", "All \"Jinzo\" you control gain 800 ATK."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: {
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          prop: "negated_effects",
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "field",
            filter: {
              names: ["jinzo"],
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 800,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Cyber Energy Shock" });
