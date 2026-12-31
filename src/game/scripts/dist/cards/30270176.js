// GENERATED from 30270176.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30270176, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by other monsters' activated effects, whose original ATK is 3000 or less.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this attacking card destroys a monster by battle: You can activate this effect; this card can make a second attack during this Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "attack_twice",
        dur: "end_turn",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your End Phase: Each player takes 3000 damage.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: (g) => {
      g.damage(g.player, 3000);
      g.damage(g.opponent, 3000);
    },
  });
}, { name: "Crimson Nova the Dark Cubic Lord" });
