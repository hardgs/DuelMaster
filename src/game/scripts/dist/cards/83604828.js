// GENERATED from 83604828.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(83604828, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "If this card is destroyed by battle, distribute new Fog Counters equal to the Level of the monster that destroyed it among face-up monsters.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Cloudian - Ghost Fog" });
