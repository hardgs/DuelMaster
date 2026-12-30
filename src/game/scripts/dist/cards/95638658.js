// GENERATED from 95638658.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(95638658, (c) => {
  c.continuous({
    stat: {
      atk: -1000,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "equipped",
        },
      });
    },
    description: "The equipped monster loses 1000 ATK, but it can attack your opponent directly.",
  });
  c.trigger({
    event: "left_field",
    range: ["spell"],
    mandatory: true,
    description: "When the equipped monster leaves the field, destroy this card.",
    condition: (g) => {
      let uid = g.flag(g.card, "equip");
      return (((uid != null) && (g.eventCard != null)) && (g.eventCard.uid === uid));
    },
    operation: (g) => {
      g.destroy([g.card]);
    },
  });
}, { name: "Shooting Star Bow - Ceal" });
