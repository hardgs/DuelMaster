// GENERATED from 50491121.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(50491121, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when an opponent's monster declares an attack: You can target 1 face-up \"Heroic\" monster you control, except this card; this card gains ATK equal to that face-up monster's original ATK, until the end of the Battle Phase.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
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
          names: ["heroic"],
          kind: "monster",
          faceUp: true,
          excludeSelf: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Heroic Challenger - Spartan" });
