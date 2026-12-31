// GENERATED from 79868386.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79868386, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "This card's activation and effect cannot be negated. If you control a monster whose original name is \"Obelisk the Tormentor\": Negate the effects of 1 Effect Monster your opponent controls, and if you do, destroy it, and if you do that, for the rest of this turn, the effects of that monster are negat",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy all Spells and Traps your opponent controls."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: [],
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
}, { name: "Fist of Fate" });
