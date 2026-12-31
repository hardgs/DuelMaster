// GENERATED from 42352091.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(42352091, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no cards, except \"Numeron Wall(s)\" (Quick Effect): You can send this card from your hand or field to the GY; activate 1 \"Numeron Network\" directly from your hand or Deck.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (len(g.spellTraps(g.player)) === 0));
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When you take battle damage: You can Special Summon this card from your hand, and if you do, end the Battle Phase after the Damage Step.",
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
}, { name: "Numeron Wall" });
