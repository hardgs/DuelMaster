// GENERATED from 88264978.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(88264978, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card (from your hand) by banishing 1 face-up Dragon monster you control. You can only Special Summon \"Red-Eyes Darkness Metal Dragon\" once per turn this way. During your Main Phase: You can Special Summon 1 Dragon monster from your hand or GY, except \"Red-Eyes Darkness Metal Dragon\". You can only use this effect of \"Red-Eyes Darkness Metal Dragon\" once per turn.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && g.monsters(g.player).some((h) => {
        let $0, $1;
        return (!(T(truthy(h.raw.faceDown))) && (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon"));
      }));
    },
    cost: (g) => {
      let pool = g.monsters(g.player).filter((h) => {
        let $0, $1;
        return ((!(T(truthy(h.raw.faceDown))) && (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "dragon")) && (h.uid !== g.card.uid));
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      g.banish(pool[0], {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.specialSummon(g.card);
    },
  });
}, { name: "Red-Eyes Darkness Metal Dragon" });
