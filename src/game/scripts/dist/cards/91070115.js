// GENERATED from 91070115.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91070115, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn, you can remove 1 A-Counter from an opponent's monster to destroy 1 Spell or Trap Card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "remove",
        kind: "A",
        n: 1,
        sel: {
          t: "cards",
          who: "opponent",
          where: "spelltrap",
          filter: {
            kind: "spell",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Alien Telepath" });
