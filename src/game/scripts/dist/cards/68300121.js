// GENERATED from 68300121.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(68300121, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    description: "If this card is Xyz Summoned: You can detach 1 material from this card; add 1 Level 4 or higher Normal Monster from your Deck or GY to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["At the start of the Damage Step, if this card battles an opponent's monster with"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "event",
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
}, { name: "Magikey Spirit - Vepartu" });
