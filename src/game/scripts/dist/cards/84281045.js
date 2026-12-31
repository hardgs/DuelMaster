// GENERATED from 84281045.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84281045, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if a card in the Monster Zone moves to another Monster Zone (except during the Damage Step): You can activate 1 of these effects; ● Level 5 or higher \"Vaylantz\" monsters you currently control gain 1200 ATK until the end of this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send this face-up card from the Spell & Trap Zone to the GY, then target 1 Effec"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "both",
            where: "spelltrap",
            filter: {
              kind: "spelltrap",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Vaylantz Wave - Master Phase" });
