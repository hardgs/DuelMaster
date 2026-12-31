// GENERATED from 82434071.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(82434071, (c) => {
  c.ignition({
    range: ["hand", "grave"],
    description: "During your Draw Phase, if you have no cards in your hand, instead of conducting your normal draw: You can banish this card from your GY, then activate 1 of these effects; ● Place 1 \"Infernity\" card from your Deck on top of your Deck.",
    condition: (g) => {
      return (len(g.hand(g.player)) === 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Set 1 \"Void\" Spell/Trap directly from your Deck."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["void"],
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Infernity Pawn" });
