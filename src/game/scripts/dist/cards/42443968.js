// GENERATED from 42443968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42443968, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Gains these effects while you control an \"Amazoness\" monster or \"Harpie Lady\".",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Face-up monsters your opponent controls are changed to Attack Position and must ", "Once per battle, when an opponent's monster declares an attack: You can halve it"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "atk",
          factor: 0.5,
          dur: "permanent",
        });
      }
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the Standby Phase: You can Set 1 Spell/Trap from your GY or banishment that mentions \"Harpie Lady\", except \"Eyelluring Mirror Wall\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Eyelluring Mirror Wall" });
