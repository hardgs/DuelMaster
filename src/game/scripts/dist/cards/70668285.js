// GENERATED from 70668285.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(70668285, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can send 1 \"Star Seraph\" monster from your hand to the Graveyard; this card gains ATK equal to the original ATK of the sent monster, until the End Phase.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "hand",
        n: 1,
        filter: {
          names: ["star seraph"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Star Seraph Sword" });
