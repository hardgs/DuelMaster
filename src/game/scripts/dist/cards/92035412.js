// GENERATED from 92035412.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92035412, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When any face-up \"Vylon\" Equip Card(s) you control are destroyed (except during the Damage Step): You can Special Summon an equal or lower number of \"Vylon\" Tuner monsters from your Deck. They cannot be used as Synchro Material Monsters, except for the Synchro Summon of a \"Vylon\" Synchro Monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["vylon"],
            kind: "monster",
            isTuner: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "extraSummon",
        kind: "synchro",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["vylon"],
            kind: "monster",
            isSynchro: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Vylon Element" });
