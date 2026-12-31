// GENERATED from 56727340.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(56727340, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 \"Superheavy Samurai\" monster you control; equip this card from your hand or field to that monster you control.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["superheavy samurai"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave", "spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have no Spells/Traps in your GY and this card was equipped to a monster by this card's effect: You can Special Summon this equipped card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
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
}, { name: "Superheavy Samurai Soulgaia Booster" });
