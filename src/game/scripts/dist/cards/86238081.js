// GENERATED from 86238081.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(86238081, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "2 Level 7 Dragon-Type monsters\nIf you can Pendulum Summon Level 7, you can Pendulum Summon this face-up card in your Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSummon",
      });
      await kit_op(g, {
        op: "pendulumSummon",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    mandatory: true,
    description: "If this card is Xyz Summoned using an Xyz Monster as Material, it gains these effects.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["It can make a second attack during each Battle Phase.", "Once per turn: You can detach 1 Xyz Material from it; destroy as many cards your"], "Choose an effect");
      if ((opt === 1)) {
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
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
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
          atk: 200,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Odd-Eyes Raging Dragon" });
