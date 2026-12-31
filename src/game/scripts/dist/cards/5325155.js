// GENERATED from 5325155.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(5325155, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a \"Mayakashi\" monster(s) in your possession, except \"Tsukahagi, the Poisonous Mayakashi\", is destroyed by battle or an opponent's card effect, while this card is in the GY: You can Special Summon this card.",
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
}, { name: "Tsukahagi, the Poisonous Mayakashi" });
