// GENERATED from 1295442.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(1295442, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "If this card is in your hand or GY (except during the Damage Step) (Quick Effect): You can target 1 \"Icejade\" monster you control; equip this card to that monster you control.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["icejade"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["spell", "field"],
    description: "While this card is equipped to a monster: You can Special Summon this card.",
    condition: (g) => {
      return ((g.flag(g.card, "equip") != null) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Icejade Creation Aegirocassis" });
