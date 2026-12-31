// GENERATED from 31600513.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(31600513, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when an opponent's monster declares an attack: You can send 1 card from your Spell & Trap Zone to the GY; return that opponent's monster to the hand.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "opponent",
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
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "During your Standby Phase: You can Special Summon 1 \"Baby Mantis Token\" (Insect/WIND/Level 1/ATK 500/DEF 500).",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Baby Mantis",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "WIND",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can banish this card from your GY; Special Summon 1 \"Baby Mantis Token\".",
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
        op: "token",
        count: 1,
        name: "Baby Mantis",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
}, { name: "Praying Mantis" });
