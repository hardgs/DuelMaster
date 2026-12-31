// GENERATED from 63926180.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63926180, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects, but you cannot declare attacks for the rest of this turn, except with Fusion Monsters; ● Special Summon 1 \"Aiwass, Divine Spirit of the Law\" from your Deck or GY.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Take 1 \"Aleister\" monster from your Deck, and either send it to the GY or banish", "Look at 3 random face-down cards in your opponent's Extra Deck, and if you do, b"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "banish",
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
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
        });
      }
    },
  });
}, { name: "Sacred Spirit Sword Aiwass" });
