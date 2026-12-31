// GENERATED from 18897163.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(18897163, (c) => {
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you have a \"D/D\" card in your other Pendulum Zone: You can Special Summon 1 \"D/D/D\" Xyz Monster from your Extra Deck, except \"D/D/D Super Doom King Dark Armageddon\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["d/d/d"],
            kind: "monster",
            isXyz: true,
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
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    description: "When this card is Xyz Summoned: You can attach 1 face-up \"D/D\" Pendulum Monster from your Extra Deck to this card as material.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Pendulum Monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can detach 1 material from this card, then target monsters your opponent controls, equal to the number of Pendulum Monsters you control; destroy them.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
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
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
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
}, { name: "D/D/D Super Doom King Dark Armageddon" });
