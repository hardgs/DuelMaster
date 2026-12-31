// GENERATED from 18482473.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18482473, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● If your \"Elemental HERO\" monster attacks a Defense Position monster this turn, inflict piercing battle damage to your opponent.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target cards your opponent controls, up to the number of \"Elemental HERO\" monste", "Add to your hand or Special Summon 1 \"Elemental HERO\" monster from your GY.", "\"Elemental HERO\" monsters can attack directly this turn. Flash!\" per turn."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "monster",
            who: "opponent",
            filter: {
              names: ["elemental hero"],
              kind: "monster",
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              names: ["elemental hero"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "H.E.R.O. Flash!" });
