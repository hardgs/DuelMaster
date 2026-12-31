// GENERATED from 6133894.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(6133894, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot be Normal Summoned or Set. This card cannot be Special Summoned except by Tributing 1 face-up \"Warrior of Zera\" on your side of the field while \"Pandemonium\" is on the field. If \"Pandemonium\" is on your side of the field when you Special Summon this card, your opponent discards 3 ra",
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Mazera DeVille" });
