// GENERATED from 22160245.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(22160245, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props: ["piercing"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When this card destroys a monster by battle and sends it to the Graveyard: Inflict damage to your opponent equal to either the ATK or DEF (whichever is higher) of the destroyed monster in the Graveyard.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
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
        stat: "def",
        mult: 1,
      });
    },
  });
}, { name: "Evil HERO Inferno Wing" });
