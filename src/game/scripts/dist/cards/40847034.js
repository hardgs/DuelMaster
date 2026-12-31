// GENERATED from 40847034.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(40847034, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 \"Kewl Tune\" monster in your field or GY; apply these effects in sequence, also for the rest of this turn after this card resolves, you cannot Special Summon, except Tuners.",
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
          names: ["kewl tune"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Apply that target's effect that activates when it is sent to the GY as Synchro M", "Return that target to the hand. You can activate up to 2 \"Kewl Tune Playlist\" pe"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "target",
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
}, { name: "Kewl Tune Playlist" });
