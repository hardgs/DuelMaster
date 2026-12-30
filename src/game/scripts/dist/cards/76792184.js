// GENERATED from 76792184.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, tonum, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(76792184, (c) => {
  c.activate({
    description: "Ritual Summon 1 magician of black chaos Ritual Monster (tribute monsters from your hand/field with total Level >= 8 as approximation).",
    condition: (g) => {
      return (((g.freeMonsterZones(g.player) > 0) && !(!(T(truthy(g.deck(g.player, (h) => {
        let $0;
        return (T($0 = [["magician of black chaos"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        })) ? h.isRitual() : $0);
      })[0]))))) || !(!(T(truthy(g.hand(g.player, (h) => {
        let $0;
        return (T($0 = [["magician of black chaos"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        })) ? h.isRitual() : $0);
      })[0])))));
    },
    operation: async (g) => {
      let $0, $1, $2, $3, $4, $5, $6;
      let pool = aconcat(g.hand(g.player).filter((h) => {
        return h.isMonster();
      }), g.monsters(g.player).filter((h) => {
        return !(T(truthy(h.raw.faceDown)));
      }));
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let need = 8;
      let total = 0;
      let chosen = [];
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: len(pool),
        title: ("Tribute monsters with total Level" + (T($1 = (T($0 = truthy(need)) ? (" >= " + need) : $0)) ? $1 : " of the Ritual Monster")),
      });
      if (!(T(truthy(len(ts))))) {
        return;
      }
      $2 = ts;
      for (let $i3 = 0; $i3 < $2.length; $i3++) {
        const _ = $i3 + 1; const t = $2[$i3];
        total = (total + tonum((T($4 = (T($3 = truthy(t.level)) ? t.level : $3)) ? $4 : 0)));
      }
      if (T(truthy((T($5 = truthy(need)) ? (total < need) : $5)))) {
        g.log("Total Level too low");
        return;
      }
      $6 = ts;
      for (let $i3 = 0; $i3 < $6.length; $i3++) {
        const _ = $i3 + 1; const t = $6[$i3];
        g.sendToGrave(t, {
          reason: "tribute",
        });
      }
      let target = aconcat(g.hand(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isRitual()) ? h.name.toLowerCase().includes("magician of black chaos") : $0);
      }), g.deck(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isRitual()) ? h.name.toLowerCase().includes("magician of black chaos") : $0);
      }))[0];
      if (!(T(truthy(target)))) {
        g.log("No matching Ritual Monster");
        return;
      }
      g.specialSummon(target, {
        position: "attack",
      });
    },
  });
}, { name: "Black Magic Ritual" });
