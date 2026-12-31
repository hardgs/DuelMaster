// GENERATED from 9161357.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok, kit_target } from '../kit.js';

export default defineCard(9161357, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    description: "When this card is Xyz Summoned: You can target 1 \"Number\" monster in your Graveyard; equip that target to this card.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["number"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Number 6: Chronomaly Atlandis" });
