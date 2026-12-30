// GENERATED from 25857246.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(25857246, (c) => {
  c.ignition({
    range: ["hand"],
    description: "Ritual Summon this card (approximation): tribute monsters from your hand/field with total Level >= its Level.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    limit: {
      count: 1,
      per: "duel",
    },
    operation: async (g) => {
      let $0, $1, $2, $3, $4;
      let pool = aconcat(g.hand(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isMonster()) ? (h.uid !== g.card.uid) : $0);
      }), g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      }));
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: len(pool),
        title: "Tribute monsters for the Ritual Summon",
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      let total = 0;
      $0 = ts;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const t = $0[$i3];
        total = (total + tonum((T($2 = (T($1 = truthy(t.level)) ? t.level : $1)) ? $2 : 0)));
      }
      if (T(truthy((T($3 = truthy(0)) ? (total < 0) : $3)))) {
        g.log(("Total Level too low (" + total + " < 0)"));
        return;
      }
      $4 = ts;
      for (let $i3 = 0; $i3 < $4.length; $i3++) {
        const _ = $i3 + 1; const t = $4[$i3];
        g.sendToGrave(t, {
          reason: "tribute",
        });
      }
      g.specialSummon(g.card, {
        position: "attack",
      });
    },
  });
}, { name: "Nekroz of Valkyrus" });
