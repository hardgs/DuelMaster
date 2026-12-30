// GENERATED from 84366728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84366728, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card, but place it on the bottom of the Deck when it leaves the field.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Vanguard of the Underground Emperor" });
