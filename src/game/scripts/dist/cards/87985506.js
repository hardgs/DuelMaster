// GENERATED from 87985506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87985506, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon 1 Level 7 or lower \"Archfiend\" monster from your hand or Deck, or if you have an \"Archfiend\" Ritual Monster in your face-up Extra Deck, you can Special Summon up to 1 each of \"Royal Archfiend\", \"Duke Archfiend\", and \"Highness Archfiend\" from your hand and/or Deck instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["archfiend"],
            kind: "monster",
            levelMax: 7,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Archfiend Playtime" });
