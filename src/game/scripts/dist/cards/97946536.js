// GENERATED from 97946536.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97946536, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(This card is always treated as an \"Inzektor\" card.)\nSend 1 other \"Inzektor\" card from your hand or face-up field to the GY, then activate 1 of these effects; ● Choose 1 \"Inzektor\" monster from your Deck and either Special Summon it, or equip it to 1 \"Inzektor\" monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Zektrike Kou-ou" });
