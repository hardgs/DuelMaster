// GENERATED from 1621413.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(1621413, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card has \"Dark Rebellion Xyz Dragon\" as material, it gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn: You can detach 1 material from this card, then target 1 face-up m", "When your opponent activates a monster effect (Quick Effect): You can detach 1 m"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "negate",
          destroy: true,
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "monster",
              isXyz: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Dark Requiem Xyz Dragon" });
