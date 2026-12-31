// GENERATED from 54702678.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54702678, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can make a second attack during each Battle Phase.",
    props: ["attack_twice"],
  });
  c.continuous({
    range: ["monster"],
    description: "This card cannot attack your opponent directly.",
    props: ["cannot_attack"],
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "After damage calculation, if this card attacked an opponent's monster: Negate the effects of that monster (including in the Graveyard).",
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
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle: Inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Barbaroid, the Ultimate Battle Machine" });
