// GENERATED from 19280589.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(19280589, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent from the Monster Zone to the GY: You can Special Summon 1 \"Tellus Wing Token\" (Fairy/LIGHT/Level 1/ATK 0/DEF 0).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Tellus Wing",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "LIGHT",
      });
    },
  });
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While you control a \"Tellus Wing Token\": You can banish this card from your GY and 1 Spell from your hand; Special Summon 2 \"Tellus Wing Tokens\", also you cannot Special Summon for the rest of this turn, except from your hand.",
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
        count: 2,
        name: "Tellus Wing Tokens",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
}, { name: "Tellus the Little Angel" });
