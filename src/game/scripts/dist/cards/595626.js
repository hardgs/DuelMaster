// GENERATED from 595626.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(595626, (c) => {
  c.trigger({
    range: ["hand"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When an opponent's monster declares an attack: You can discard this card, then target 1 monster in either GY, except this card; Special Summon it to your field, but send it to the GY during the End Phase.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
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
        where: "grave",
        who: "both",
        filter: {
          kind: "monster",
          excludeSelf: true,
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
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is destroyed by battle or card effect and sent to the GY: You can add 1 \"Monster Reborn\" from your Deck or GY to your hand during the End Phase of this turn.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["monster reborn"],
            kind: "monster",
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
}, { name: "Ankuriboh" });
