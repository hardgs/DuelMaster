// GENERATED from 60095092.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(60095092, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Place 1 \"Vaylantz\" Pendulum Monster from your Deck in your Pendulum Zone. If a card is in a Field Zone: You can banish this card from your GY, then target 1 \"Vaylantz\" monster in your Main Monster Zone; move that monster you control to an adjacent (horizontal) Monster Zone.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["vaylantz"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Vaylantz Wakening - Solo Activation" });
