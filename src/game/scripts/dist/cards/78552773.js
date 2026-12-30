// GENERATED from 78552773.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(78552773, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If sent from the field to the GY by a card effect: Special Summon 1 \"oracle of the sun\" from your Deck.",
    condition: (g) => {
      let $0, $1, $2, $3;
      return (T($3 = truthy((T($2 = truthy((T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (g.event.from === "monster") : $1))) ? g.deck(g.player).some((h) => {
        return h.name.toLowerCase().includes("oracle of the sun");
      }) : $2))) ? (g.freeMonsterZones(g.player) > 0) : $3);
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        return h.name.toLowerCase().includes("oracle of the sun");
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 oracle of the sun",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0]);
      }
    },
  });
}, { name: "Supay" });
