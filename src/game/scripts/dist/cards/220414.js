// GENERATED from 220414.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(220414, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "At the start of your Battle Phase: You can place 1 counter on this card (max. 2).",
    condition: (g) => {
      return (((g.phase === "battle") || (("battle" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1: Once per turn, when an opponent's monster declares an attack: You can negate ", "2: You can Tribute this card; banish all monsters on the field, until your oppon"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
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
        });
      }
    },
  });
}, { name: "Performapal Turn Trooper" });
