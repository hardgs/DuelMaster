// GENERATED from 62420419.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62420419, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card can only be Ritual Summoned with the Ritual Spell Card, \"Final Ritual of the Ancients\". Once per turn, by discarding 1 Spell Card from your hand, take control of 1 monster on your opponent's side of the field until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Reshef the Dark Being" });
