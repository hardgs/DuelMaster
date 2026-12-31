// GENERATED from 18621798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(18621798, (c) => {
  c.quick({
    range: ["hand"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a monster effect is activated while this monster is on the field (Quick Effect): You can negate the activation, and if you do, destroy 1 other FIRE monster in your hand or field.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            attribute: "FIRE",
            kind: "monster",
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "destroyed",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is destroyed and sent to the GY: You can target 1 FIRE Beast, Beast-Warrior, or Winged Beast monster in your GY, except \"Fire King Avatar Arvata\"; Special Summon it, but it has its effects negated, also it is destroyed during the End Phase.",
    condition: (g) => {
      return kit_self_ok(g, "card");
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
          names: ["fire king avatar arvata"],
          race: "Winged Beast",
          attribute: "FIRE",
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
        pos: "attack",
      });
    },
  });
}, { name: "Fire King Avatar Arvata" });
