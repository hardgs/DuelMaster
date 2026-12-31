// GENERATED from 88923963.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(88923963, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a \"Noble Arms\" Equip Spell becomes equipped to this card: You can Special Summon 1 \"Noble Knight Token\" (Warrior/LIGHT/Level 4/ATK 1000/DEF 1000), also you cannot Special Summon monsters for the rest of this turn, except \"Noble Knight\" monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Noble Knight",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "LIGHT",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While this card is equipped with a \"Noble Arms\" Equip Spell, all other \"Noble Knight\" monsters you control gain 500 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["noble arms", "noble knight"],
        kind: "spell",
      }, t, g));
    },
  });
}, { name: "Noble Knight Iyvanne" });
