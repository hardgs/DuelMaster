// GENERATED from 36319131.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(36319131, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Except during the Damage Step (Quick Effect): You can target 1 Warrior Fusion Monster you control; equip this card from your field or GY to that monster you control as an Equip Spell.",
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
          race: "Warrior",
          kind: "monster",
          isFusion: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While this card is equipped to \"Flame Swordsman\" or a monster that mentions it, the equipped monster gains 700 ATK and can make a second attack during each Battle Phase.",
    stat: {
      atk: 700,
    },
  });
}, { name: "Fighting Flame Dragon" });
