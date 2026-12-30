// GENERATED from 66594927.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(66594927, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "your opponent takes no battle damage from attacks involving that face-up monster until the end of this turn, also its ATK becomes (permanently) the combined original ATK of all \"Meklord\" monsters you currently control.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          names: ["meklord"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "opponent",
      });
    },
  });
}, { name: "Meklord Deflection" });
