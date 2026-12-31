// GENERATED from 55569674.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(55569674, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "(This card is always treated as a \"Noble Arms\" card.)\nThe equipped monster gains 500 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return (g.flag(g.card, "equip") === t.uid);
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "When this card is sent from the field to the Graveyard: You can target 1 \"Guardian Eatos\" you control; it gains 500 ATK for each banished monster.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.from !== "hand") : $0)) ? (g.event.from !== "deck") : $1)) ? (g.event.from !== "extra") : $2);
    },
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
          names: ["guardian eatos"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Celestial Sword - Eatos" });
