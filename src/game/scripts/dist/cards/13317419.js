// GENERATED from 13317419.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(13317419, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "equip this card to that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          pos: "attack",
          atkMin: 800,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "equip",
        sel: {
          t: "target",
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 800,
        def: 0,
        dur: "permanent",
      });
    },
  });
  c.activate({
    description: "destroy it",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
          kind: "any",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.trigger({
    event: "left_field",
    range: ["spell"],
    mandatory: true,
    description: "When the equipped monster leaves the field, destroy this card.",
    condition: (g) => {
      let uid = g.flag(g.card, "equip");
      return (((uid != null) && (g.eventCard != null)) && (g.eventCard.uid === uid));
    },
    operation: (g) => {
      g.destroy([g.card]);
    },
  });
}, { name: "Rocket Hand" });
