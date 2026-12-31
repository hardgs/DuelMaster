// GENERATED from 43270827.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(43270827, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a monster effect, while you control a \"Therion\" monster: You can activate 1 of these effects; ● Negate that effect.",
    condition: (g) => {
      return (((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster()) && (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["therion"],
          kind: "monster",
        },
      }, g)) > 0));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish that monster. If you have \"Endless Engine Argyro System\" in your GY at ac"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Therion Cross" });
