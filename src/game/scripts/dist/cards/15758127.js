// GENERATED from 15758127.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15758127, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can pay 700 LP, then activate 1 of the following effects; ● Add 1 \"Ursarctic\" monster from your GY to your hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Tribute 2 \"Ursarctic\" monsters (even if face-down), and if you do, Special Summo"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "tribute",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              names: ["ursarctic"],
              kind: "monster",
              faceUp: false,
            },
            n: {
              min: 1,
              max: 2,
            },
          },
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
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
}, { name: "Ursarctic Quint Charge" });
