// GENERATED from 100465003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(100465003, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control no monsters, you can activate this card the turn it was Set. When your opponent activates a Spell/Trap Card and you have a Level 7 or higher DARK monster with 2500 DEF in your field or GY: Negate the activation, and if you do, destroy that card, then if this card was activated during ",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Neither player can activate Spell/Trap Cards for the rest of this turn."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "lock",
          who: "both",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Domain of the Dark Ruler" });
