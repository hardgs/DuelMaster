// GENERATED from 55749927.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55749927, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Banish 1 Equip Spell you control or in your GY, then you can destroy 1 card on the field.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy 1 \"Roland\" monster you control, then Special Summon in Defense Position "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              names: ["roland"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              race: "Warrior",
              attribute: "FIRE",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 3,
            },
          },
          pos: "defense",
        });
      }
    },
  });
}, { name: "Horn of Olifant" });
