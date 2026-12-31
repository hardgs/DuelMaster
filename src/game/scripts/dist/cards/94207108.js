// GENERATED from 94207108.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94207108, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Once per battle, during damage calculation, if this card battles a monster (Quick Effect): You can Special Summon 1 of your \"Marincess\" Monster Cards equipped to this card, also this card cannot be destroyed by that battle, and you take no battle damage from that battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["marincess"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this card in its owner's possession is destroyed by an opponent's card: You can Special Summon 1 Link-3 or lower \"Marincess\" monster from your GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["marincess"],
            kind: "monster",
            isLink: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Marincess Wonder Heart" });
