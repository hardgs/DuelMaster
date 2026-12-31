// GENERATED from 21364070.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(21364070, (c) => {
  c.ignition({
    range: ["spell", "field"],
    description: "You can target 1 \"Yosenju\" card in your Pendulum Zone; for the rest of this turn, its Pendulum Scale becomes 11, also you cannot Special Summon monsters, except \"Yosenju\" monsters (even if this card leaves the field).",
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
          names: ["yosenju"],
        },
      });
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your End Phase: Return this card to the hand.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is Normal or Special Summoned: You can target 1 card your opponent controls; return it to the hand.",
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
        where: "field",
        who: "opponent",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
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
  c.continuous({
    range: ["monster"],
    description: "Each time a card(s) on the field is returned to the hand or Main Deck by your card effect, while this card is on the field: All \"Yosenju\" monsters you currently control gain 500 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["yosenju"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Mayosenju Hitot" });
