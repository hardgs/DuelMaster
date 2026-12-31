// GENERATED from 78663366.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(78663366, (c) => {
  c.quick({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a card or effect is activated (except during the Damage Step): You can banish this card you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "During the next Standby Phase, return this card banished by this effect to the field, and if you do, it gains 300 ATK.",
    stat: {
      atk: 300,
    },
  });
}, { name: "Evilswarm Thunderbird" });
