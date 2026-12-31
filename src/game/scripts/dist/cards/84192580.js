// GENERATED from 84192580.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(84192580, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "If you control no cards (Quick Effect): You can discard this card; apply these effects this turn.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (len(g.spellTraps(g.player)) === 0));
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Each time your opponent Normal or Special Summons a monster(s) from the hand, im", "Once, during this End Phase, if the number of cards in your hand is more than th"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "shuffle",
        });
      }
    },
  });
}, { name: "Mulcharmy Purulia" });
