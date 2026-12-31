// GENERATED from 27944249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(27944249, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card destroys a monster by battle and sends it to the Graveyard: You can target 1 Level 3 or lower \"Gusto\" monster in your Graveyard; Special Summon that target in face-up Defense Position.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["gusto"],
          kind: "monster",
          levelMax: 3,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Windaar, Sage of Gusto" });
