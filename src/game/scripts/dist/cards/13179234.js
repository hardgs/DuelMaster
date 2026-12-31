// GENERATED from 13179234.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(13179234, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 1 \"Vaylantz\" Field Spell from your Deck to your hand, then you can apply the following effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy 1 Pendulum Monster Card you control, and if you do, add 1 \"Senet Switch\""], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["senet switch"],
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is in your GY, except the turn it was sent there: You can banish this card; place 1 face-up \"Vaylantz\" Pendulum Monster from your Extra Deck in your Pendulum Zone.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Vaylantz Wars - The Place of Beginning" });
