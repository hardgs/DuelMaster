// GENERATED from 37684215.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(37684215, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Fusion Sword Murasame Blade",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          race: "Warrior",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a Warrior-Type monster. It gains 800 ATK. While equipped to a monster, this card cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a Warrior-Type monster. It gains 800 ATK. While equipped to a monster, this card cannot be destroyed by card effects.",
    stat: {
      atk: 800,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
}, { name: "Fusion Sword Murasame Blade" });
