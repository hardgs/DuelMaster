// GENERATED from 24094653.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(24094653, (c) => {
  c.activate({
    description: "Fusion Summon 1 Fusion Monster from your Extra Deck, using monsters from your hand or field as material (approximation: pick any 2).",
    condition: (g) => {
      let $0;
      return (T($0 = g.extraDeck(g.player).some((h) => {
        return h.isFusion();
      })) ? (g.freeMonsterZones(g.player) > 0) : $0);
    },
    operation: async (g) => {
      let $0;
      let mats = aconcat(g.hand(g.player).filter((h) => {
        return h.isMonster();
      }), g.monsters(g.player).filter((h) => {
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
}, { name: "Polymerization" });
