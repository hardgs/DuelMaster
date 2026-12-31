// GENERATED from 69840739.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69840739, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "you can activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When a monster effect is activated on the field OR when a Normal Spell/Trap Card", "You can detach 1 Xyz Material from this card; each player with a hand shuffles t"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Artifact Durendal" });
