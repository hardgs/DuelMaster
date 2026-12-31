// GENERATED from 28868394.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(28868394, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by the effects of \"Hole\" Normal Traps.",
    props: ["indestructible_effect"],
  });
  c.ignition({
    range: ["hand"],
    description: "You can send 1 Set Trap you control to the GY; Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          kind: "trap",
          faceUp: false,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If you control no cards in your Spell & Trap Zone: You can banish this card from your GY, then target 1 \"Hole\" Normal Trap in your GY; Set it to your field.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) === 0) && (len(g.spellTraps(g.player)) === 0));
    },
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
        where: "grave",
        who: "me",
        filter: {
          names: ["hole"],
          kind: "trap",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Traptrix Vesiculo" });
