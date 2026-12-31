// GENERATED from 74841885.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74841885, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot be Special Summoned. If you Tribute Summon this card by Tributing 1 of the following monsters, this card gets the appropriate effect:\n● LIGHT Fairy-Type monster: Negate the effects of all Spell Cards.\n● DARK Fiend-Type monster: Negate the effects of all Trap Cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tributeSummon",
        sel: {
          t: "self",
        },
        tributes: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Fairy",
            attribute: "LIGHT",
            kind: "spell",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "trap",
          },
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
}, { name: "Sky Scourge Invicil" });
