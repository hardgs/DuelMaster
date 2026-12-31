// GENERATED from 40493210.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(40493210, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 Normal Monster or \"Magikey\" monster (except a Token), then target up to 2 Normal Monsters and/or \"Magikey\" monsters in your GY whose total Levels equal 8 or less; Special Summon those monsters in Defense Position, then you can apply 1 of the following effects immediately after this effect ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["magikey"],
          kind: "monster",
          isNormal: true,
          isToken: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 2,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["magikey"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Synchro Summon 1 \"Magikey\" Synchro Monster using monsters you control.", "Xyz Summon 1 \"Magikey\" Xyz Monster using monsters you control."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "synchro",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              names: ["magikey"],
              kind: "monster",
              isSynchro: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "xyz",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              names: ["magikey"],
              kind: "monster",
              isXyz: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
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
}, { name: "Magikey Locking" });
