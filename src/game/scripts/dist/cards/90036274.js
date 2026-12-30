// GENERATED from 90036274.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90036274, (c) => {
  c.ignition({
    range: ["spell"],
    description: "Special Summon this card from your Pendulum Zone.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can place this card in your Pendulum Zone.",
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSet",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Clear Wing Fast Dragon" });
