// GENERATED from 25415161.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25415161, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a card or effect: You can return 1 \"Springans\" Xyz Monster you control to the Extra Deck, then apply 1 of these effects.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Negate that activated effect.", "Special Summon 1 Level 8 monster from your GY. If a face-up Xyz Monster you cont"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "monster",
              level: 8,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "opponent",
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
          atk: -1000,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Springans Interluder" });
