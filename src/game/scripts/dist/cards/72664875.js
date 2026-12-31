// GENERATED from 72664875.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(72664875, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be targeted, or destroyed by, your opponent's card effects.",
    props: ["cannot_be_targeted"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    mandatory: true,
    description: "When this card declares an attack: Halve your opponent's LP.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card destroys a monster by battle: You can activate this effect; this card can make a second attack during this Battle Phase.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If you take effect damage: Inflict damage to your opponent equal to the damage you took.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Crimson Nova Trinity the Dark Cubic Lord" });
