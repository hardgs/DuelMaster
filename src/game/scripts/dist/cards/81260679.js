// GENERATED from 81260679.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(81260679, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle, also your opponent takes any battle damage you would have taken from battles involving this card.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["hand"],
    description: "You can reveal this card in your hand; add 1 \"Mikanko\" card from your Deck to your hand, except \"Ohime the Manifested Mikanko\", then discard 1 card.",
    cost: (g) => {
      g.reveal([g.card]);
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["mikanko"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
  c.quick({
    range: ["grave"],
    speed: 2,
    description: "You can target 1 Equip Spell in your GY; equip it to 1 appropriate monster on the field.",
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
          kind: "spell",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Ohime the Manifested Mikanko" });
