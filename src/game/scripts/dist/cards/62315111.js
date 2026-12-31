// GENERATED from 62315111.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(62315111, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "If this card destroys a monster with an A-Counter by battle, it can attack once again in a row.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: (g) => {
    },
  });
}, { name: "Alien Hunter" });
