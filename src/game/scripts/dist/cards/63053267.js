// GENERATED from 63053267.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(63053267, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "\"Tindangle\" monsters in your Main Monster Zones cannot be destroyed by battle or your opponent's card effects.",
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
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
    description: "You can banish this card from your GY and discard 1 \"Tindangle\" card; add 1 \"Nagel's Protection\" from your Deck to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["tindangle"],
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
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["nagel's protection"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Nagel's Protection" });
