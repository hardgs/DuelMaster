// GENERATED from 31386180.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(31386180, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "At the end of the Battle Phase, if this card attacked or was attacked: Target 1 card your opponent controls; destroy that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: [],
      });
    },
    operation: async (g) => {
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
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your End Phases: Detach 1 Xyz Material from this card.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Tiras, Keeper of Genesis" });
