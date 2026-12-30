// GENERATED from 79086452.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79086452, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by discarding 1 \"Gimmick Puppet\" monster.",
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
}, { name: "Gimmick Puppet Bisque Doll" });
