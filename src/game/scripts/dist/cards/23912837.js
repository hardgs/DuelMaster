// GENERATED from 23912837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(23912837, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "Target 1 \"Shaddoll\" monster in your GY; Special Summon it in face-up or face-down Defense Position.",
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
          names: ["shaddoll"],
          kind: "monster",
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
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "You can banish this card and 1 \"Shaddoll\" card from your GY, then activate 1 of these effects; ● Change 1 face-down monster you control to face-up Defense Position.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Change 1 face-up monster you control to face-down Defense Position."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "facedown",
        });
      }
    },
  });
}, { name: "Resh Shaddoll Incarnation" });
