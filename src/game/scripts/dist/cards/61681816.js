// GENERATED from 61681816.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates } from '../kit.js';

export default defineCard(61681816, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you control a monster(s) whose original Type is Beast, Insect, Plant, or Rock: You can declare 1 of those Types you control; this card becomes that declared Type.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          race: "Beast",
          kind: "monster",
        },
      }, g)) > 0);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card has applied this effect, also apply the following effects while it remains in the Monster Zone.",
    operation: (g) => {
    },
  });
}, { name: "Propa Gandake" });
