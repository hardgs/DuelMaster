// GENERATED from 69039982.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_target } from '../kit.js';

export default defineCard(69039982, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Crusadia\" Link Monsters on the field gain 500 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["crusadia"],
        kind: "monster",
        isLink: true,
      }, t, g);
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can target 1 \"Crusadia\" Link Monster you control; this turn (even if this card leaves the field), it can attack all monsters your opponent controls once each, also other monsters you control cannot attack.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["crusadia"],
          kind: "monster",
          isLink: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Crusadia Revival" });
