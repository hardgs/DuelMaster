// GENERATED from 22842214.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(22842214, (c) => {
  c.ignition({
    range: ["banished"],
    description: "You can target any number of your banished Fish, Sea Serpent, and Aqua-Type monsters; equip them to this card.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 99,
          all: true,
        },
        where: "banished",
        who: "me",
        filter: {
          race: "Sea Serpent",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this face-up card on the field would be destroyed, you can destroy 1 of those cards, instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 1000 ATK while equipped with a monster(s) by this effect.",
    stat: {
      atk: 1000,
    },
  });
}, { name: "Sea Lancer" });
