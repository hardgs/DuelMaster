// GENERATED from 2978414.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2978414, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you control no other monsters: You can detach 1 Xyz Material from this card, then activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 Dragon-Type monster from your hand.", "Target 1 Dragon-Type monster your opponent controls; take control of that target", "Dragon-Type monsters your opponent controls cannot activate their effects until "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              race: "Dragon",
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "control",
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
              race: "Dragon",
              kind: "monster",
            },
          },
          who: "me",
        });
      }
    },
  });
}, { name: "Number 46: Dragluon" });
