// GENERATED from 42901635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(42901635, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can banish 1 Level 4 or lower \"Magnet Warrior\" monster from your Graveyard, then target 1 card your opponent controls; destroy it.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["magnet warrior"],
          race: "Warrior",
          kind: "monster",
          levelMax: 4,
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
        where: "field",
        who: "opponent",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "If this card is destroyed by battle, or if this card in its owner's possession is destroyed by an opponent's card effect: You can target 1 each of your banished \"Alpha The Electromagnet Warrior\", \"Beta The Electromagnet Warrior\", and \"Gamma The Electromagnet Warrior\"; Special Summon them.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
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
          names: ["alpha the electromagnet warrior", "beta the electromagnet warrior", "gamma the electromagnet warrior"],
          race: "Warrior",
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
}, { name: "Berserkion the Electromagna Warrior" });
