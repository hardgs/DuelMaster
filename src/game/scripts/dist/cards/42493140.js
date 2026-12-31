// GENERATED from 42493140.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(42493140, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase: You can place this card you control and 1 \"Centur-Ion\" monster from your hand or Deck, except \"Centur-Ion Trudea\", in your Spell & Trap Zones as face-up Continuous Traps, also you cannot Special Summon \"Centur-Ion Trudea\" for the rest of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase, if this card is a Continuous Trap: You can Special Summon this card, then you can increase its Level by 4.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "level",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 4,
        dur: "end_turn",
      });
    },
  });
}, { name: "Centur-Ion Trudea" });
