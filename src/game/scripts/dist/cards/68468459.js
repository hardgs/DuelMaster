// GENERATED from 68468459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(68468459, (c) => {
  c.trigger({
    event: "summoned",
    description: "If this card is Normal or Special Summoned: discard 1 card; Fusion Summon 1 Fusion Monster from your Extra Deck using monsters from either field as material.",
    condition: (g) => {
      let $0, $1, $2, $3;
      return (T($3 = truthy((T($2 = truthy((T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (len(g.hand(g.player)) > 0) : $1))) ? g.extraDeck(g.player).some((h) => {
        return h.isFusion();
      }) : $2))) ? (g.freeMonsterZones(g.player) > 0) : $3);
    },
    operation: async (g) => {
      let $0;
      let hs = await g.selectCards({
        from: g.hand(g.player),
        min: 1,
        max: 1,
        title: "Discard 1 card",
      });
      if (!(T(truthy(len(hs))))) {
        return;
      }
      g.discard(hs[0], {
        reason: "cost",
      });
      let mats = aconcat(g.hand(g.player).filter((h) => {
        return h.isMonster();
      }), g.monsters("both").filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      }));
      if ((len(mats) < 2)) {
        return;
      }
      let picked = await g.selectCards({
        from: mats,
        min: 2,
        max: 2,
        title: "Choose 2 Fusion Materials",
      });
      if ((len(picked) < 2)) {
        return;
      }
      let fusions = g.extraDeck(g.player).filter((h) => {
        return h.isFusion();
      });
      let f = await g.selectCards({
        from: fusions,
        min: 1,
        max: 1,
        title: "Choose 1 Fusion Monster to Summon",
      });
      if (!(T(truthy(len(f))))) {
        return;
      }
      $0 = picked;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const _ = $i3 + 1; const p = $0[$i3];
        g.sendToGrave(p, {
          reason: "material",
        });
      }
      g.specialSummon(f[0]);
    },
  });
}, { name: "Fallen of Albaz" });
