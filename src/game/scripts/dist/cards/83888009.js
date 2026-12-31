// GENERATED from 83888009.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(83888009, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute all Xyz Monsters you control, then target 1 of your banished Xyz Monsters; Special Summon it, then you can attach your \"Number\" Xyz Monsters that are banished and/or in your GY to it as material, that have a number between \"101\" and \"107\" in their name, up to the number of monsters Tributed ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          kind: "monster",
          isXyz: true,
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
        where: "banished",
        who: "me",
        filter: {
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "During the End Phase of the turn you activated this card, each player takes 300 damage for each card in their hand.",
    operation: (g) => {
      g.damage(g.player, 300);
      g.damage(g.opponent, 300);
    },
  });
}, { name: "Rebirth of the Seventh Emperors" });
