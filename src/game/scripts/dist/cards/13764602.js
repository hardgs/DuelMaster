// GENERATED from 13764602.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13764602, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can add 1 \"Dual Avatar\" monster from your Deck to your hand. If you control a \"Dual Avatar\" Effect Monster: You can Special Summon 1 \"Dual Avatar Spirit Token\" (Warrior/LIGHT/Level 2/ATK 0/DEF 0), also you cannot Special Summon monsters from the Extra Deck for the re",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["dual avatar"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Dual Avatar Spirit",
        atk: 0,
        def: 0,
        level: 2,
        attribute: "LIGHT",
      });
    },
  });
}, { name: "Perfect Sync - A-Un" });
