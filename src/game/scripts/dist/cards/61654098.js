// GENERATED from 61654098.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(61654098, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All \"World Chalice\" monsters on the field gain 300 ATK/DEF.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["world chalice"],
        kind: "monster",
      }, t, g);
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if a face-up \"World Chalice\" monster you control is destroyed by battle, or leaves the field because of an opponent's card effect: You can target 1 \"World Chalice\" monster in your GY; Special Summon it in Defense Position.",
    condition: (g) => {
      return (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        names: ["world chalice"],
        kind: "monster",
        faceUp: true,
      }, g.event.card, g));
    },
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
          names: ["world chalice"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "World Legacy Discovery" });
