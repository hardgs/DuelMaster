// GENERATED from 65844845.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(65844845, (c) => {
  c.ignition({
    range: ["grave"],
    description: "If this card is in your Graveyard: You can banish 1 Insect-Type monster from your Graveyard to target 1 face-up \"Inzektor\" monster you control; equip this card from the Graveyard to that target.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          race: "Insect",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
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
          names: ["inzektor"],
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While this card is equipped to a monster, that monster's original ATK becomes 2000, and if it attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props: ["piercing"],
  });
}, { name: "Inzektor Giga-Cricket" });
