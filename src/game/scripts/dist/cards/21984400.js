// GENERATED from 21984400.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(21984400, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Remove Spell Counters from your field to activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2: Return 1 \"Mythical Beast\" Pendulum Monster you control to the hand.", "4: Special Summon 1 face-up \"Mythical Beast\" Pendulum Monster from your Extra De", "6: Special Summon 1 face-up Pendulum Monster from your Extra Deck."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              names: ["mythical beast"],
              race: "Beast",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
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
            where: ["extra", "deck"],
            filter: {
              names: ["mythical beast"],
              race: "Beast",
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
        await kit_op(g, {
          op: "counter",
          mode: "add",
          kind: "Spell",
          n: 2,
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              kind: "monster",
              faceUp: true,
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
}, { name: "Beast Magic Attack" });
