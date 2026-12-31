// GENERATED from 23857661.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(23857661, (c) => {
  c.quick({
    range: ["hand", "grave"],
    speed: 2,
    description: "You can banish this card from your Graveyard and send 1 \"Bujin\" monster from your hand to the Graveyard; you take no damage this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "hand",
        n: 1,
        filter: {
          names: ["bujin"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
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
}, { name: "Bujingi Fox" });
