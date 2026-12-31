// GENERATED from 32453837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32453837, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle, also you take no damage from battles involving this card.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "When an attack is declared: You can activate 1 of these effects; ● Detach 1 material from this card, and if you do, place 1 Hallucination Counter on 1 face-up monster your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Hallucination",
        n: 1,
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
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
  c.ignition({
    range: ["monster"],
    description: "(The effects, if any, of monsters with Hallucination Counters are negated.) ● Inflict damage to your opponent equal to the ATK of 1 monster with a Hallucination Counter.",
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
}, { name: "Number 2: Ninja Shadow Mosquito" });
