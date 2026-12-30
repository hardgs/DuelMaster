// GENERATED from 9888196.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9888196, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Send 1 card from your hand to the Graveyard to destroy all Spell/Trap Cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Ally of Justice Decisive Armor" });
