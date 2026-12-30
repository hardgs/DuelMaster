// GENERATED from 36553319.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(36553319, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control no Spell/Trap Cards: Special Summon this card from your hand.",
    condition: (g) => {
      return ((len(g.spellTraps(g.player)) === 0) && (g.freeMonsterZones(g.player) > 0));
    },
    limit: {
      count: 1,
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If this card is sent to the GY: banish 1 monster on the field (until End Phase approximation).",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (len(g.monsters("both")) > 0) : $1);
    },
    operation: async (g) => {
      let pool = g.monsters("both");
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Banish 1 monster",
      });
      if (T(truthy(len(ts)))) {
        g.banish(ts[0]);
      }
    },
  });
}, { name: "Farfa, Malebranche of the Burning Abyss" });
