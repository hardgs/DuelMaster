// GENERATED from 63144961.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(63144961, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 \"Stardust Dragon\", or 1 Synchro Monster that mentions it, that you control, then activate 1 of these effects; ● Equip 1 face-up monster your opponent controls to that target.",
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
          names: ["stardust dragon"],
          race: "Dragon",
          kind: "monster",
          isSynchro: true,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["It can attack directly this turn.", "This turn, each time it destroys an opponent's monster by battle, inflict damage"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "damagePer",
          who: "opponent",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          stat: "atk",
          mult: 1,
        });
      }
    },
  });
}, { name: "Majestic Absorption" });
