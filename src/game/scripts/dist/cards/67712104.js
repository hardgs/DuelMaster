// GENERATED from 67712104.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(67712104, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by your opponent's monster effects while this card is in the Extra Monster Zone.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "damage_step",
    mandatory: true,
    description: "During the Damage Step, if this card battles an opponent's monster, that opponent's monster is unaffected by card effects, except its own.",
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["hand"],
    description: "When this card, or your \"Marincess\" Link Monster this card points to, is targeted for an attack: You can send 1 \"Marincess\" monster from your hand to the GY; for that battle, your monster cannot be destroyed by battle and you take no battle damage.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "hand",
        n: 1,
        filter: {
          names: ["marincess"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
    },
  });
}, { name: "Marincess Crystal Heart" });
