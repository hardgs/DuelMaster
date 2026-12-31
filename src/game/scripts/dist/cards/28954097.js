// GENERATED from 28954097.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(28954097, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    mandatory: true,
    description: "If this card battles a monster, neither can be destroyed by that battle.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: (g) => {
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can Tribute this card; Special Summon 1 monster from your Deck that mentions \"Chimera Fusion\", except \"Mirror Swordknight\".",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tributeSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["chimera fusion", "mirror swordknight"],
            kind: "monster",
            isFusion: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
  c.quick({
    range: ["grave"],
    speed: 2,
    description: "When a monster your opponent controls activates its effect, while you control \"Chimera the Flying Mythical Beast\" (Quick Effect): You can banish this card from your field or GY; negate that effect.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Mirror Swordknight" });
