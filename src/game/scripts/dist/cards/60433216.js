// GENERATED from 60433216.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(60433216, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If a \"Red Dragon Archfiend\" monster you control battles, during damage calculation: Make that monster you control unable to be destroyed by that battle, and if you do, Special Summon this card as a Normal Monster (Fiend-Type/Tuner/FIRE/Level 1/ATK 0/DEF 0). (This card is also still a Trap Card.)",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "King Scarlet" });
