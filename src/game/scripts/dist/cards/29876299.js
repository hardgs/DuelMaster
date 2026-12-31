// GENERATED from 29876299.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(29876299, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can discard 1 card; add 2 \"Megalith\" monsters (1 Level 4 or lower and 1 Level 8 or higher) from your Deck to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["megalith"],
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you Ritual Summon a \"Megalith\" monster (except during the Damage Step): You can activate 1 of these effects (but you can only use each of these effects of \"Megalith Anastasis\" once per turn); ● Draw 2 cards, then discard 1 card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Tribute 1 monster your opponent controls."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "tribute",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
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
}, { name: "Megalith Anastasis" });
