// GENERATED from 37092104.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(37092104, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is Normal or Special Summoned: You can target 1 monster that mentions \"Atlantis, City of the Sea Dragon\" in your GY; Special Summon it in Defense Position.",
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
          names: ["atlantis, city of the sea dragon"],
          race: "Dragon",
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
  c.quick({
    range: ["monster"],
    speed: 3,
    description: "When your opponent activates a monster effect (Quick Effect): You can banish this card from your field or GY, and send 1 face-up \"Umi\" you control to the GY; negate that activated effect.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster());
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          names: ["umi"],
          faceUp: true,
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
}, { name: "Monster Arms of Atlantis" });
