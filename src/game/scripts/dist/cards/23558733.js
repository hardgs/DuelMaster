// GENERATED from 23558733.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(23558733, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card you control is destroyed and sent to the Graveyard, inflict 800 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "During your End Phase, you can remove from play 1 Plant-Type monster from your Graveyard to Special Summon this card from your Graveyard in Defense Position.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.phase === "end") && g.isMyTurn)) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
}, { name: "Phoenixian Cluster Amaryllis" });
