// GENERATED from 43004235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43004235, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control a \"Plunder Patroll\" monster: Draw cards equal to the number of Equip Cards you control +1, then shuffle cards from your hand into the Deck equal to the number of Equip Cards you control. If you Special Summon a \"Plunder Patroll\" monster(s) from the Extra Deck, while this card is in yo",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["The equipped monster gains 500 ATK."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 500,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Plunder Patroll Parrrty" });
