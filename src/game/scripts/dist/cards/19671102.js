// GENERATED from 19671102.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(19671102, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    description: "During your Main Phase: You can activate this effect; discard 1 \"Tindangle\" card, and if you do, apply 1 of these effects.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Change 1 face-down Defense Position monster you control to face-up Attack Positi", "Change 1 face-up Attack Position monster you control to face-down Defense Positi"], "Choose an effect");
      if ((opt === 2)) {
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
}, { name: "Stairs of Mail" });
