// GENERATED from 75524092.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(75524092, (c) => {
  c.continuous({
    stat: {
      atk: 300,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "equipped",
        },
      });
    },
    description: "The equipped monster gains 300 ATK.",
  });
  c.activate({
    range: ["hand"],
    description: "After that, Special Summon 1 \"Evil Token\" (Fiend-Type/DARK/Level 7/ATK 2500/DEF 2500) on your opponent's side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "opponent",
          where: "deck",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            attribute: "DARK",
            names: ["evil token"],
            level: 7,
            atk: 2500,
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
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
}, { name: "Vicious Claw" });
