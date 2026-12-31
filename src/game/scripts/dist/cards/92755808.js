// GENERATED from 92755808.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92755808, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains the following effect(s) while there is a monster(s) with the following Attribute(s) on the field.\n● FIRE: This card gains 500 ATK.\n● EARTH: Negate the effects of Effect Monsters destroyed by battle with this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Element Saurus" });
