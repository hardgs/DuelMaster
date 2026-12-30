// GENERATED from 83011278.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(83011278, (c) => {
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    description: "If destroyed by battle: Special Summon 1 DARK monster with 1500 or less ATK from your Deck.",
    condition: (g) => {
      return ((((g.event.card === g.card) && (g.event.reason === "battle")) && (g.event.from === "monster")) && (g.freeMonsterZones() > 0));
    },
    operation: async (g) => {
      let pool = g.deck(g.player, (x) => {
        return ((x.isMonster() && (x.attribute === "DARK")) && (x.baseAtk <= 1500));
      });
      let pick = await g.selectCards({
        from: pool,
        title: "Special Summon 1 DARK monster (ATK 1500 or less)",
      });
      if ((len(pick) > 0)) {
        g.specialSummon(pick[0]);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Mystic Tomato" });
