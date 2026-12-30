// GENERATED from 72892473.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(72892473, (c) => {
  c.activate({
    description: "Both players discard their hands, then draw the same number of cards.",
    condition: (g) => {
      return (g.canDraw(g.player, (len(g.hand(g.player)) - 1)) && g.canDraw(g.opponent, len(g.hand(g.opponent))));
    },
    operation: (g) => {
      let mine = len(g.hand(g.player));
      let theirs = len(g.hand(g.opponent));
      g.discard(g.hand(g.player));
      g.discard(g.hand(g.opponent));
      g.draw(g.player, mine);
      g.draw(g.opponent, theirs);
    },
  });
}, { name: "Card Destruction" });
